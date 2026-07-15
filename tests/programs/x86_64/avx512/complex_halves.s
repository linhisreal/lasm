.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm3,[rbx+384]
vmovdqu64 zmm22,[rbx+64]
vmovdqu64 zmm9,[rbx+384]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcsh xmm3,xmm22,xmm9
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+320]
vmovdqu64 zmm29,[rbx+384]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcsh xmm24{k7},xmm29,xmm29
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+192]
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm20,[rbx+384]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph xmm29,xmm14,xmmword ptr [rbx+256]
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+320]
vmovdqu64 zmm5,[rbx+0]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcsh xmm26{k3}{z},xmm5,dword ptr [rbx+448]
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+192]
vmovdqu64 zmm17,[rbx+256]
vmovdqu64 zmm26,[rbx+64]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph ymm16,ymm17,ymm26
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm0,[rbx+128]
vmovdqu64 zmm24,[rbx+128]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfmulcsh xmm14{k2},xmm0,xmm24
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+256]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vfcmulcsh xmm25{k5}{z},xmm18,xmm18
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+384]
vmovdqu64 zmm7,[rbx+384]
vmovdqu64 zmm28,[rbx+192]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfcmulcph xmm22{k7},xmm7,dword ptr [rbx+448]{1to4}
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+192]
vmovdqu64 zmm7,[rbx+320]
vmovdqu64 zmm8,[rbx+192]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfcmulcsh xmm16,xmm7,xmm8,{rn-sae}
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+256]
vmovdqu64 zmm17,[rbx+192]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfmulcsh xmm28{k4},xmm17,xmm17
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+320]
vmovdqu64 zmm6,[rbx+0]
vmovdqu64 zmm27,[rbx+256]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfmulcsh xmm8,xmm6,xmm27
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+64]
vmovdqu64 zmm23,[rbx+256]
vmovdqu64 zmm29,[rbx+448]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph zmm11{k3}{z},zmm23,zmmword ptr [rbx+256]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+448]
vmovdqu64 zmm23,[rbx+128]
vmovdqu64 zmm29,[rbx+64]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vfcmaddcsh xmm1,xmm23,dword ptr [rbx+128]
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+256]
vmovdqu64 zmm18,[rbx+128]
vmovdqu64 zmm12,[rbx+448]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vfmulcph zmm19,zmm18,dword ptr [rbx+64]{1to16}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+128]
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm18,[rbx+320]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfcmulcph xmm28{k5},xmm29,dword ptr [rbx+256]{1to4}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+384]
vmovdqu64 zmm26,[rbx+320]
vmovdqu64 zmm29,[rbx+192]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph zmm2,zmm26,zmm29
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+384]
vmovdqu64 zmm21,[rbx+0]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vfcmulcph zmm18,zmm21,zmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+320]
vmovdqu64 zmm18,[rbx+448]
vmovdqu64 zmm4,[rbx+256]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcph zmm27{k2},zmm18,zmm4
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+448]
vmovdqu64 zmm17,[rbx+0]
vmovdqu64 zmm21,[rbx+448]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcph ymm23{k1},ymm17,ymm21
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+128]
vmovdqu64 zmm12,[rbx+192]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcsh xmm0,xmm12,dword ptr [rbx+192]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm24,[rbx+64]
vmovdqu64 zmm13,[rbx+192]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph ymm14,ymm24,ymmword ptr [rbx+0]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+448]
vmovdqu64 zmm15,[rbx+128]
vmovdqu64 zmm14,[rbx+0]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph ymm12{k5}{z},ymm15,dword ptr [rbx+64]{1to8}
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+0]
vmovdqu64 zmm13,[rbx+128]
vmovdqu64 zmm1,[rbx+192]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vfmaddcsh xmm8,xmm13,xmm1
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+0]
vmovdqu64 zmm13,[rbx+0]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfmulcsh xmm17{k3},xmm13,xmm13,{ru-sae}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+448]
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm20,[rbx+192]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddcsh xmm22{k7}{z},xmm29,xmm20,{rd-sae}
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+448]
vmovdqu64 zmm12,[rbx+64]
vmovdqu64 zmm30,[rbx+320]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcsh xmm9,xmm12,xmm30
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+384]
vmovdqu64 zmm5,[rbx+0]
vmovdqu64 zmm0,[rbx+128]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph xmm8{k4},xmm5,xmmword ptr [rbx+384]
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm22,[rbx+320]
vmovdqu64 zmm8,[rbx+320]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfmaddcsh xmm9,xmm22,dword ptr [rbx+256]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+320]
vmovdqu64 zmm23,[rbx+0]
vmovdqu64 zmm17,[rbx+384]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfmaddcsh xmm24{k5},xmm23,xmm17
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+0]
vmovdqu64 zmm14,[rbx+0]
vmovdqu64 zmm10,[rbx+384]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfcmulcsh xmm29,xmm14,dword ptr [rbx+320]
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+448]
vmovdqu64 zmm12,[rbx+192]
vmovdqu64 zmm31,[rbx+256]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcph xmm4{k3}{z},xmm12,xmmword ptr [rbx+0]
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+384]
vmovdqu64 zmm3,[rbx+448]
vmovdqu64 zmm19,[rbx+448]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph zmm27{k2},zmm3,zmmword ptr [rbx+320]
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+448]
vmovdqu64 zmm19,[rbx+64]
vmovdqu64 zmm17,[rbx+128]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcsh xmm21,xmm19,xmm17
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm22,[rbx+256]
vmovdqu64 zmm15,[rbx+0]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfmulcph zmm11{k7},zmm22,zmm15
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+0]
vmovdqu64 zmm15,[rbx+256]
vmovdqu64 zmm29,[rbx+192]
kmovq k1,[rbx+640]
kmovq k3,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vfmulcph zmm19,zmm15,dword ptr [rbx+0]{1to16}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+64]
vmovdqu64 zmm8,[rbx+384]
vmovdqu64 zmm16,[rbx+128]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph ymm10{k3}{z},ymm8,ymmword ptr [rbx+128]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+64]
vmovdqu64 zmm5,[rbx+256]
vmovdqu64 zmm8,[rbx+384]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddcph zmm7{k6}{z},zmm5,dword ptr [rbx+448]{1to16}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+320]
vmovdqu64 zmm14,[rbx+384]
vmovdqu64 zmm9,[rbx+64]
kmovq k1,[rbx+704]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph zmm5{k4}{z},zmm14,zmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm12,[rbx+64]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmulcph zmm29,zmm11,dword ptr [rbx+0]{1to16}
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+64]
vmovdqu64 zmm5,[rbx+192]
vmovdqu64 zmm4,[rbx+448]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfcmulcph ymm21{k6}{z},ymm5,ymm4
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+320]
vmovdqu64 zmm25,[rbx+0]
vmovdqu64 zmm24,[rbx+256]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfcmaddcsh xmm2,xmm25,dword ptr [rbx+384]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+128]
vmovdqu64 zmm24,[rbx+0]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfcmaddcph ymm17,ymm24,ymm24
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+0]
vmovdqu64 zmm12,[rbx+384]
vmovdqu64 zmm3,[rbx+192]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfcmulcph zmm0{k5}{z},zmm12,zmm3,{rd-sae}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+192]
vmovdqu64 zmm6,[rbx+128]
vmovdqu64 zmm9,[rbx+448]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfmulcph ymm24{k1},ymm6,ymm9
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+192]
vmovdqu64 zmm12,[rbx+192]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph zmm30,zmm12,dword ptr [rbx+128]{1to16}
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+0]
vmovdqu64 zmm24,[rbx+64]
vmovdqu64 zmm4,[rbx+320]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph xmm7,xmm24,xmmword ptr [rbx+128]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+448]
vmovdqu64 zmm6,[rbx+0]
vmovdqu64 zmm23,[rbx+192]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfmaddcph ymm2{k5}{z},ymm6,ymm23
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+128]
vmovdqu64 zmm15,[rbx+192]
vmovdqu64 zmm17,[rbx+256]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfmaddcsh xmm19,xmm15,xmm17
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+192]
vmovdqu64 zmm31,[rbx+448]
vmovdqu64 zmm4,[rbx+256]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfcmaddcph zmm14{k7},zmm31,zmmword ptr [rbx+64]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+64]
vmovdqu64 zmm21,[rbx+448]
vmovdqu64 zmm29,[rbx+384]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfmulcsh xmm7,xmm21,dword ptr [rbx+64]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+192]
vmovdqu64 zmm7,[rbx+256]
vmovdqu64 zmm25,[rbx+384]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph ymm19{k2},ymm7,ymm25
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+448]
vmovdqu64 zmm5,[rbx+256]
vmovdqu64 zmm13,[rbx+0]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfcmaddcph ymm18{k3},ymm5,ymm13
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+320]
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm15,[rbx+448]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddcsh xmm25{k3},xmm10,xmm15
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+128]
vmovdqu64 zmm3,[rbx+64]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph xmm22{k5},xmm3,xmm3
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm31,[rbx+128]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfcmaddcph zmm11{k5}{z},zmm31,zmm18
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+0]
vmovdqu64 zmm31,[rbx+64]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph ymm12{k4},ymm31,ymm31
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+192]
vmovdqu64 zmm27,[rbx+0]
vmovdqu64 zmm10,[rbx+192]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfmulcph ymm8,ymm27,ymmword ptr [rbx+128]
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+448]
vmovdqu64 zmm27,[rbx+256]
vmovdqu64 zmm3,[rbx+64]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfcmulcph zmm1,zmm27,zmm3
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+448]
vmovdqu64 zmm30,[rbx+320]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfcmaddcph zmm5,zmm30,zmm18
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+384]
vmovdqu64 zmm0,[rbx+384]
vmovdqu64 zmm14,[rbx+320]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmulcph ymm30,ymm0,dword ptr [rbx+128]{1to8}
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
lea rsi,[rip+out]
lea rdx,[rip+hex]
1:
xor eax,eax
crc32 rax,qword ptr [rsi+0]
crc32 rax,qword ptr [rsi+8]
crc32 rax,qword ptr [rsi+16]
crc32 rax,qword ptr [rsi+24]
crc32 rax,qword ptr [rsi+32]
crc32 rax,qword ptr [rsi+40]
crc32 rax,qword ptr [rsi+48]
crc32 rax,qword ptr [rsi+56]
crc32 rax,qword ptr [rsi+64]
crc32 rax,qword ptr [rsi+72]
mov ecx,8
2:
rol eax,4
mov r8d,eax
and r8d,15
lea r9,[rip+dig]
mov r8b,[r9+r8]
mov [rdx],r8b
inc rdx
dec ecx
jnz 2b
mov byte ptr [rdx],10
inc rdx
add rsi,128
cmp rsi,rdi
jb 1b
lea rsi,[rip+hex]
sub rdx,rsi
mov edi,1
mov eax,1
syscall
xor edi,edi
mov eax,60
syscall
.data
dig: .ascii "0123456789abcdef"
cw: .long 0
.balign 64
pool:
.quad 0x3d604000bf00c87d,0x7fa87af539a24100,0x4c54fde84aa9fda0,0xa7092da7d8afbf62,0x3ffd7e045002a87,0xba706dbd7da85cfc,0x43003c9046ac2c40,0x5000fbff47abce00
.quad 0x9a2388004300fbff,0xcea27c00d7823950,0x8cd338007c00983f,0x7e00d04d43004000,0xd2fb0001fc008400,0xb6806659430055c9,0x7cb65497fc002e00,0x7bffb000458c0001
.quad 0x4fefd2835cae564b,0x3ffc87897252280,0xbdd86f0caae02f18,0x3ff80004300c4de,0x4430d63ed1034100,0xd4b74a007c004bcd,0xcc708e941a0003ff,0x40154000c080cc08
.quad 0xd47004008001fbff,0x53004500fc003800,0xc88c5e807131d3bc,0x5160410073acc70a,0xb38b03ff44da4500,0xcc3df9a0ffc4a4e0,0x83ff7b90af38fd46,0x3c005e007e002cdb
.quad 0x43003d00af23fe01,0x8001fc00e500c718,0x3ff258804007660,0xb2804100fe00fd23,0xa800d6b0330383ff,0x33003a397d004500,0x4481304ec2b94500,0xb8992c47329d98ec
.quad 0x4188fe01d1004300,0x4f7000014100fbff,0xb3943f803e40527c,0xc5554800d4f4bab6,0x449cbd35a9544000,0xceb586207d007c00,0xe3250b70fcacaddf,0xfd237bffd1e8d620
.quad 0x7d0048f1578083ff,0x48a3bc003a804d70,0xbc007bffcd008000,0x4c3ab60eb09e9966,0x84004300d1407cc6,0x390032cb3350bc00,0x9400c1a704003600,0x7378aee32c1d24a7
.quad 0x7bff4b86fbff174d,0x3c007d0040003e00,0xac00400031c4b34b,0x4a6c6c6cbc004780,0xba1fd1054fdd0000,0xb860b533cb62114b,0x520000014300468b,0x7c003800d4714200
.quad 0x38f38156ffffffff,0xd272054480000000,0x8158c4a15810cd58,0xc542ab367d777544,0x820fd39dffffffff,0x1d60f60ccf86a14b,0xffffffffffffffff,0x80000000ff1594dd
.quad 0x3fa4f03729aaace0,0xcf06ee3a5ebdb106,0x59b708fd083984a5,0x14fc53c730a0fc93,0x3d73463dd264fbe6,0xd5ce14d0ddbc90a9,0x3d56d30e,0x9c36f06e6ec91df8
.quad 0xa9debcf3fb1659f1,0xe061994800c6cef8,0x9d82d38ab7791e84,0x12bbb1f8500f1db8,0x8322948e3547cff7,0x9df1c52b364968ac,0xc707420ed1540681,0xcd9fdaba5dea17f0
.quad 0xffffffff3b19d2c3,0x3bb3684eba74585a,0x9f8bb4aa64bcf5e4,0x3238c1cfcf6f8164,0x3bc13a8411d97a35,0x2da085ef0425a662,0xdbe767befd1ace5b,0xf11f07ce
.quad 0xd41985fecc67ffff,0xd2bf23b0fa6e552b,0x7daf800004b26bfc,0xd0f5145ac39a3893,0xafc9c730d87aee1a,0x7d23ae8c0000d028,0x94e757c4dce59177,0xffff8000ffffbb54
.quad 0x1a4063133009f121,0x9df3ffffb1c2dd54,0x3566a09c8000b9a1,0xe91d3bf051a6,0x97836521a6cf0000,0x2bbd18f9ffff,0xea0988a7d1a8b26d,0x3bedd50f020fe0ce
.quad 0x8b16510df5ebfcff,0x80000000e2eb0fda,0x9426c57200000000,0xffffffff2b56d3cc,0x5adcd85f2904e6bf,0xf09bf922ffffffff,0x2a637c8be59112ff,0x93f7111ac91a4326
.quad 0xffffffffffffffff,0xffffffffffffffff,0xd8d837bc8bca824,0xdaf69233bb63f539,0x8000000000000000,0xffffffffffffffff,0x8000000000000000,0x98609f5979801c00
.bss
.balign 64
out: .zero 7680
hex: .zero 15360
