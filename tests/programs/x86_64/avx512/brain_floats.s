.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm31,[rbx+448]
vmovdqu64 zmm23,[rbx+448]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps zmm31{k4},zmm31,zmm23
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+0]
vmovdqu64 zmm7,[rbx+448]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps ymm22{k7}{z},ymm22,ymm7
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1024]
vmovdqu64 zmm1,[rbx+1152]
vmovdqu64 zmm27,[rbx+1408]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm11{k1}{z},ymm1,ymmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+640]
vmovdqu64 zmm21,[rbx+1280]
vmovdqu64 zmm18,[rbx+1216]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm24,dword ptr [rbx+1344]{1to16}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+64]
vmovdqu64 zmm0,[rbx+320]
vmovdqu64 zmm16,[rbx+384]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vdpbf16ps xmm23{k1}{z},xmm0,xmm16
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+320]
vmovdqu64 zmm22,[rbx+64]
vmovdqu64 zmm23,[rbx+64]
kmovq k1,[rbx+704]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps ymm6,ymm22,ymm23
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+1152]
vmovdqu64 zmm12,[rbx+1408]
kmovq k1,[rbx+640]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm26{k3}{z},ymm12,ymmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+192]
vmovdqu64 zmm28,[rbx+0]
vmovdqu64 zmm29,[rbx+64]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vdpbf16ps xmm2,xmm28,xmm29
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+832]
vmovdqu64 zmm8,[rbx+1472]
vmovdqu64 zmm2,[rbx+1024]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm23{k4},xmm2
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+256]
vmovdqu64 zmm26,[rbx+320]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps zmm6{k6}{z},zmm6,zmm26
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1024]
vmovdqu64 zmm11,[rbx+1408]
vmovdqu64 zmm0,[rbx+1408]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm6{k5},ymm11,ymmword ptr [rbx+1280]
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+384]
vmovdqu64 zmm0,[rbx+320]
vmovdqu64 zmm2,[rbx+128]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps xmm4,xmm0,xmm2
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+256]
vmovdqu64 zmm14,[rbx+0]
vmovdqu64 zmm18,[rbx+256]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps xmm31,xmm14,xmm18
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+896]
vmovdqu64 zmm5,[rbx+1472]
vmovdqu64 zmm22,[rbx+1472]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm24,xmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+768]
vmovdqu64 zmm24,[rbx+1216]
vmovdqu64 zmm21,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm6{k5}{z},ymm21
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+128]
vmovdqu64 zmm14,[rbx+384]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vdpbf16ps xmm15{k3}{z},xmm14,xmmword ptr [rbx+0]
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1216]
vmovdqu64 zmm22,[rbx+1152]
vmovdqu64 zmm5,[rbx+1088]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm13,zmm22,dword ptr [rbx+1216]{1to16}
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+640]
vmovdqu64 zmm7,[rbx+1152]
vmovdqu64 zmm27,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm29,zmm27
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+832]
vmovdqu64 zmm11,[rbx+1088]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm28,zmm11
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+0]
vmovdqu64 zmm8,[rbx+384]
vmovdqu64 zmm1,[rbx+320]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vdpbf16ps ymm20{k2}{z},ymm8,ymmword ptr [rbx+0]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+192]
vmovdqu64 zmm12,[rbx+320]
vmovdqu64 zmm7,[rbx+64]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps zmm20,zmm12,zmm7
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+576]
vmovdqu64 zmm16,[rbx+1024]
vmovdqu64 zmm0,[rbx+1216]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm8{k4}{z},dword ptr [rbx+1216]{1to4}
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+1472]
vmovdqu64 zmm26,[rbx+1024]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm17{k5},zmm26,zmmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+1152]
vmovdqu64 zmm3,[rbx+1024]
vmovdqu64 zmm13,[rbx+1472]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm5{k2},ymm3,ymmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+512]
vmovdqu64 zmm30,[rbx+1472]
vmovdqu64 zmm3,[rbx+1088]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm7{k7},xmmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+128]
vmovdqu64 zmm26,[rbx+192]
vmovdqu64 zmm28,[rbx+384]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vdpbf16ps xmm31{k7}{z},xmm26,xmmword ptr [rbx+320]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+896]
vmovdqu64 zmm6,[rbx+1408]
vmovdqu64 zmm27,[rbx+1216]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm5{k4}{z},dword ptr [rbx+1088]{1to16}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+832]
vmovdqu64 zmm12,[rbx+1152]
vmovdqu64 zmm16,[rbx+1216]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm20,zmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+64]
vmovdqu64 zmm21,[rbx+64]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps ymm15,ymm15,dword ptr [rbx+128]{1to8}
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1280]
vmovdqu64 zmm17,[rbx+1216]
vmovdqu64 zmm26,[rbx+1088]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm7,zmm17,zmm26
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1216]
vmovdqu64 zmm21,[rbx+1472]
vmovdqu64 zmm23,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm30,zmm21,zmm23
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+128]
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm25,[rbx+64]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vdpbf16ps zmm31{k6}{z},zmm22,zmm25
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+1024]
vmovdqu64 zmm10,[rbx+1472]
vmovdqu64 zmm0,[rbx+1152]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 xmm4,xmm10,xmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+1088]
vmovdqu64 zmm6,[rbx+1344]
vmovdqu64 zmm12,[rbx+1408]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm4{k3}{z},zmm6,zmm12
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+1152]
vmovdqu64 zmm21,[rbx+1280]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtne2ps2bf16 xmm29,xmm21,xmm21
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+1152]
vmovdqu64 zmm22,[rbx+1408]
vmovdqu64 zmm11,[rbx+1472]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm17{k5},zmm22,dword ptr [rbx+1280]{1to16}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm28,[rbx+0]
vmovdqu64 zmm24,[rbx+320]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps ymm9,ymm28,ymmword ptr [rbx+256]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+192]
vmovdqu64 zmm21,[rbx+256]
vmovdqu64 zmm22,[rbx+256]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps xmm10,xmm21,xmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+832]
vmovdqu64 zmm18,[rbx+1280]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm26{k7}{z},zmm18
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1344]
vmovdqu64 zmm31,[rbx+1088]
vmovdqu64 zmm3,[rbx+1216]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm14{k1}{z},ymm31,ymmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+960]
vmovdqu64 zmm14,[rbx+1344]
vmovdqu64 zmm29,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm30{k6},xmmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+384]
vmovdqu64 zmm3,[rbx+320]
vmovdqu64 zmm17,[rbx+320]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vdpbf16ps zmm27{k3},zmm3,zmm17
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+256]
vmovdqu64 zmm26,[rbx+320]
vmovdqu64 zmm5,[rbx+320]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vdpbf16ps xmm21,xmm26,xmmword ptr [rbx+0]
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+640]
vmovdqu64 zmm12,[rbx+1408]
vmovdqu64 zmm2,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm9{k3},xmm2
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1472]
vmovdqu64 zmm5,[rbx+1216]
vmovdqu64 zmm15,[rbx+1280]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtne2ps2bf16 ymm7{k5}{z},ymm5,dword ptr [rbx+1088]{1to8}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1344]
vmovdqu64 zmm24,[rbx+1152]
vmovdqu64 zmm8,[rbx+1344]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 xmm11{k2}{z},xmm24,xmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+1280]
vmovdqu64 zmm28,[rbx+1216]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm12,zmm28,zmm28
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+320]
vmovdqu64 zmm8,[rbx+0]
vmovdqu64 zmm15,[rbx+256]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vdpbf16ps xmm19,xmm8,xmm15
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+896]
vmovdqu64 zmm22,[rbx+1344]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm3{k7}{z},zmm22
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+320]
vmovdqu64 zmm9,[rbx+384]
vmovdqu64 zmm10,[rbx+320]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdpbf16ps zmm20,zmm9,dword ptr [rbx+0]{1to16}
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+704]
vmovdqu64 zmm22,[rbx+1344]
vmovdqu64 zmm12,[rbx+1088]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm18,ymm12
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1280]
vmovdqu64 zmm15,[rbx+1216]
vmovdqu64 zmm11,[rbx+1344]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm10,zmm15,zmmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+256]
vmovdqu64 zmm15,[rbx+256]
vmovdqu64 zmm11,[rbx+384]
kmovq k1,[rbx+576]
kmovq k3,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vdpbf16ps zmm7,zmm15,dword ptr [rbx+256]{1to16}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+768]
vmovdqu64 zmm11,[rbx+1472]
vmovdqu64 zmm12,[rbx+1280]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm7,zmmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+192]
vmovdqu64 zmm5,[rbx+64]
vmovdqu64 zmm6,[rbx+256]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vdpbf16ps ymm24{k7}{z},ymm5,ymm6
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+640]
vmovdqu64 zmm2,[rbx+1152]
vmovdqu64 zmm30,[rbx+1280]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm3,dword ptr [rbx+1024]{1to16}
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+192]
vmovdqu64 zmm13,[rbx+256]
vmovdqu64 zmm3,[rbx+320]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vdpbf16ps ymm1{k4},ymm13,ymmword ptr [rbx+128]
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+1344]
vmovdqu64 zmm20,[rbx+1152]
vmovdqu64 zmm2,[rbx+1280]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtne2ps2bf16 zmm4{k6},zmm20,zmm2
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+960]
kmovq k1,[rbx+576]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm1,xmmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+704]
vmovdqu64 zmm17,[rbx+1152]
vmovdqu64 zmm14,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm20,ymm14
vmovdqu64 [rdi],zmm20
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
.quad 0x3f1a42d7bc60c103,0x4f0041f5477fc2b0,0x4222be3375664286,0xc19c40ccc0b6c058,0xc453c596c140bf10,0xc640c1fa807f3fc0,0xbe8480003ff21ebf,0xff7fbec13e6a4092
.quad 0xc895cf00c4c4416c,0xbfd2425d416b4100,0xc240c786bf80bed1,0x804f004154cf00,0x3f213c50bf36c0a1,0x41e0be00c249427c,0x402080000000e2ac,0xc8d4428719224000
.quad 0xd3b03fab0000d3d2,0xc1f0c94040482a44,0x808042b4ffc11650,0xc1d33f5f4f003d80,0x40204f0051014706,0x42f23b70c8eabf80,0x7f804020bd873e1c,0x3f804f8080003fe3
.quad 0xbdc0407c3e404f80,0x5cb14a40df00ff7f,0x10c0c8bcf5059f02,0x39c2bfcf5f003d00,0xbff15f00c0e93e93,0x3da0bf403b7441df,0x8095ca00008000,0x3fc93d6d408cbe18
.quad 0x411241c28000c1a8,0x48abbeeac7353fc0,0xbf6040833300ff80,0xbdcea94727c03e2e,0xc170bef040404f00,0xbb87be0c41363e6d,0xbfd4c2fd0080d509,0x7f7f40d8bdf0c22b
.quad 0xbfbe3f03bf803ee0,0xc18040d2d6e1a072,0x807f3980c1616bc0,0x9b93c2a33ec5be92,0x42b4af70cbd7dec4,0x3f0040dd40463f80,0xbe1342b43a7d42d2,0x4470bfebc7a4cf00
.quad 0xc0a2be2f40405f00,0x3febbe10007fbdb8,0x3f807f817f817f80,0xbe3c40063f802214,0x62a9df00bd730000,0xc23dc10340694000,0x41474f80bebec968,0xc055c010ff7f
.quad 0x3affbb2a387fff80,0xbe43007fbf194218,0xffa04270421b3fff,0xc203ff7fcf003e93,0xbea8ff804f803e99,0x3ed8ff7f00008000,0x86c7f7fbeb7bae0,0xc1f9f7737f803f69
.quad 0xffffffff55277dac,0xcc4fc4fa,0xa08b3f16600d6708,0xd8b2bb0d00000000,0xe9776df54e29d9f8,0xb8e8cb4080000000,0xf654316f49fa90a0,0xa1ddd5e680000000
.quad 0x4f68e7a80078cf,0x8085b697aa4fc34b,0x24a5167f038b8037,0x5553dd6b2300ca8b,0x787158dc6d07fa7f,0x77d754ce6d94538f,0xff57c903073280a0,0x584584655703a8ff
.quad 0x70ea7e10381dc50b,0xd5d97dcb32ae3ff0,0x41e3f3673f64a328,0xa9427a5c145d5e5,0x9ba0c9dc14f3fdc1,0xd24e828c88daff4e,0x4d8246561ef91aa2,0xf9cb8681a2f05fac
.quad 0x6187fee7f93b1931,0xf9bf8000ef60f57b,0x75949780e4050474,0x932b0f5e45165024,0xa20f1f0c7dfe45f4,0xffffa62bb492ffff,0x80008000ffffd81a,0xc18cdd1d78f64354
.quad 0xd67c1ff900000000,0x309ed644,0xffffffffd44342b8,0xd3ec194a00000000,0xa52bd5c031c6a32d,0x9abe8d82cfed6ffb,0xffffffff2dfae04f,0xd5c2a51f32605adc
.quad 0x5fcad137dcca00b7,0xa6234758ca77be2c,0xbf34e2faf4bd5a8b,0x5df0fa9280000000,0xd63e271b35256916,0x345cc728c689baad,0x763b9e5dad991adb,0x5c812cecea990e7b
.quad 0xc350bf9ec677f730,0x3fa36921514cfd27,0xd11d83c8efa02f87,0xc132a98ec4072414,0x8000000000000000,0x1b6741633044ae7a,0xcce4257e8033506e,0xf999080db205c47a
.quad 0x3b5b0deeffffffff,0xe64226e59ff49c67,0xffffffff0dcc9857,0xed500fce981ea9b0,0x6b6295c404ed11c7,0x2d6c419a5fcc2087,0x30571805bf658a45,0x7b7cd7b27f30a8a3
.quad 0x4b8ce1cb00000000,0xffa00001df000000,0xc17400003fe00000,0xc3e8000080000000,0xc1000000bef00000,0xffc123453c2a937b,0xc8418000ff7fffff,0xc54b7648bec00000
.quad 0x3f00000041540000,0xffc12345a1080000,0x4f8000004f000000,0xb9f000004f800000,0x4095800040280000,0xbf8000003f800000,0x4b30000080000000,0x52f43b5d387fc000
.quad 0x42b400003fc00000,0x3e48000033000000,0x427fd08b,0xbfb21cf5bc653695,0x7fffffc1a6573f,0xc3ce0000a59b5a5c,0x4960000042f88000,0x404000002dd2dd02
.quad 0x7f7fffff492a8000,0x8000000046420000,0x3e280000ffa00001,0x3f800000bb3523ce,0x3da00000c2126d3b,0x7f7fffffbf800000,0xbd1400003fa00000,0xc07ba5d7477fe000
.quad 0x80000001c1323fa4,0x42c727a2ff7fffff,0x477fe000c0498f31,0x97000000ff7fffff,0xbec00000be900000,0xdf000000c329d9e8,0xffc12345cf000000,0xc1e60000415402f8
.quad 0x48200000ffa00001,0x8080000042ec0000,0x364000004f000000,0x7f812345413cfff3,0x3d179dcdc257953e,0xffa00001ff7fffff,0xc915289d537ccfda,0x3f500000bf800000
.quad 0x420000003f59b2eb,0x3f188000d3c80000,0xb79c000040df24d5,0xbef10e00bf000000,0x424dc045,0x3fc00000bf5350f5,0x41717c10980e0000,0x7f812345477fe000
.quad 0x4b9e95144b200000,0xd98000000b8f0000,0xc0a60e413f08333c,0xbafc00003f616247,0xc1800000007fffff,0x141084124,0xbd5d30de,0x8f4f4359c2300000
.bss
.balign 64
out: .zero 7680
hex: .zero 15360
