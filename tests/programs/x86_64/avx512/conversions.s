.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm3,[rbx+256]
vmovdqu64 zmm12,[rbx+704]
vmovdqu64 zmm8,[rbx+960]
kmovq k1,[rbx+192]
kmovq k7,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtuqq2pd zmm3,zmm8
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+192]
vmovdqu64 zmm15,[rbx+1152]
vmovdqu64 zmm30,[rbx+1472]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtps2uqq zmm26,ymm30,{rd-sae}
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+256]
vmovdqu64 zmm30,[rbx+1728]
vmovdqu64 zmm17,[rbx+1856]
kmovq k1,[rbx+384]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttpd2qq ymm10,qword ptr [rbx+1728]{1to4}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+128]
vmovdqu64 zmm30,[rbx+704]
vmovdqu64 zmm3,[rbx+704]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtqq2ps ymm19{k5}{z},zmm3,{rd-sae}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+64]
vmovdqu64 zmm16,[rbx+2176]
vmovdqu64 zmm2,[rbx+2496]
kmovq k1,[rbx+0]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2qq ymm8,qword ptr [rbx+2496]
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+64]
vmovdqu64 zmm1,[rbx+1984]
vmovdqu64 zmm7,[rbx+1536]
kmovq k1,[rbx+320]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ps ymm11{k7},qword ptr [rbx+1792]{1to8}
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+448]
vmovdqu64 zmm0,[rbx+1408]
vmovdqu64 zmm25,[rbx+1280]
kmovq k1,[rbx+64]
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvttps2udq zmm30{k1}{z},zmm25
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+320]
vmovdqu64 zmm28,[rbx+1216]
vmovdqu64 zmm30,[rbx+1152]
kmovq k1,[rbx+128]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2qq ymm23,dword ptr [rbx+1216]{1to4}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+192]
vmovdqu64 zmm14,[rbx+2432]
vmovdqu64 zmm19,[rbx+2240]
kmovq k1,[rbx+320]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtph2udq xmm26{k6},qword ptr [rbx+2304]
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+64]
vmovdqu64 zmm19,[rbx+896]
vmovdqu64 zmm0,[rbx+896]
kmovq k1,[rbx+128]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuqq2ps ymm10{k2},zmm0,{rd-sae}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+192]
vmovdqu64 zmm2,[rbx+1984]
vmovdqu64 zmm3,[rbx+1984]
kmovq k1,[rbx+448]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2udq xmm21,xmm3
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+384]
vmovdqu64 zmm26,[rbx+1920]
kmovq k1,[rbx+256]
kmovq k4,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvttpd2uqq ymm19{k4},qword ptr [rbx+1920]{1to4}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+128]
vmovdqu64 zmm1,[rbx+2048]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2dq zmm15,ymmword ptr [rbx+2496]
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+128]
vmovdqu64 zmm2,[rbx+640]
vmovdqu64 zmm13,[rbx+896]
kmovq k1,[rbx+256]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuqq2pd zmm5{k2},zmm13,{ru-sae}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+0]
vmovdqu64 zmm11,[rbx+1600]
vmovdqu64 zmm16,[rbx+1920]
kmovq k1,[rbx+384]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ph xmm17,xmmword ptr [rbx+1600]
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+384]
vmovdqu64 zmm26,[rbx+2304]
vmovdqu64 zmm22,[rbx+2496]
kmovq k1,[rbx+64]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2qq xmm13,dword ptr [rbx+2176]
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+128]
vmovdqu64 zmm19,[rbx+2496]
vmovdqu64 zmm31,[rbx+2176]
kmovq k1,[rbx+320]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtph2udq xmm13{k1}{z},xmm31
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+448]
vmovdqu64 zmm9,[rbx+256]
vmovdqu64 zmm12,[rbx+256]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcvtudq2ph ymm23,zmm12,{ru-sae}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+256]
vmovdqu64 zmm26,[rbx+1024]
vmovdqu64 zmm28,[rbx+1280]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtneps2bf16 xmm27{k4},ymm28
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm28,[rbx+1472]
vmovdqu64 zmm3,[rbx+1088]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2ph xmm31,xmm28,33
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+256]
vmovdqu64 zmm23,[rbx+2304]
vmovdqu64 zmm12,[rbx+2048]
kmovq k1,[rbx+448]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2uw xmm0{k7}{z},xmmword ptr [rbx+2304]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm22,[rbx+1984]
vmovdqu64 zmm23,[rbx+1920]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ps ymm10{k5},zmmword ptr [rbx+1984]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+384]
vmovdqu64 zmm12,[rbx+1600]
vmovdqu64 zmm8,[rbx+1984]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2uqq zmm26{k4},qword ptr [rbx+1856]{1to8}
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+384]
vmovdqu64 zmm22,[rbx+320]
vmovdqu64 zmm20,[rbx+448]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtdq2ph ymm24{k5},dword ptr [rbx+448]{1to16}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+0]
vmovdqu64 zmm0,[rbx+1472]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2uqq ymm2,xmmword ptr [rbx+1088]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+256]
vmovdqu64 zmm0,[rbx+2304]
vmovdqu64 zmm1,[rbx+2304]
kmovq k1,[rbx+320]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvttph2uqq ymm14{k1},xmm1
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+448]
vmovdqu64 zmm24,[rbx+256]
vmovdqu64 zmm1,[rbx+192]
kmovq k1,[rbx+192]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtdq2pd zmm8,ymm1
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+128]
vmovdqu64 zmm7,[rbx+512]
vmovdqu64 zmm28,[rbx+960]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtqq2ps ymm29,zmm28,{rn-sae}
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+192]
vmovdqu64 zmm5,[rbx+576]
kmovq k1,[rbx+320]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtqq2pd zmm2{k1}{z},zmm5,{ru-sae}
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+448]
vmovdqu64 zmm18,[rbx+896]
vmovdqu64 zmm28,[rbx+960]
kmovq k1,[rbx+448]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtqq2pd ymm12{k6},ymmword ptr [rbx+512]
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+192]
vmovdqu64 zmm12,[rbx+1344]
vmovdqu64 zmm14,[rbx+1280]
kmovq k1,[rbx+384]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2uqq xmm16,dword ptr [rbx+1152]{1to2}
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+448]
vmovdqu64 zmm7,[rbx+2112]
vmovdqu64 zmm5,[rbx+2240]
kmovq k1,[rbx+128]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2udq zmm6,ymm5,{sae}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+320]
vmovdqu64 zmm14,[rbx+1664]
vmovdqu64 zmm22,[rbx+1920]
kmovq k1,[rbx+128]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2udq ymm4{k6}{z},qword ptr [rbx+1536]{1to8}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+0]
vmovdqu64 zmm2,[rbx+832]
vmovdqu64 zmm5,[rbx+640]
kmovq k1,[rbx+384]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuqq2ps ymm28,zmm5,{rn-sae}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+0]
vmovdqu64 zmm11,[rbx+576]
kmovq k1,[rbx+256]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuqq2ps ymm14{k6}{z},qword ptr [rbx+768]{1to8}
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+384]
vmovdqu64 zmm6,[rbx+128]
vmovdqu64 zmm28,[rbx+0]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2ps zmm10{k5},dword ptr [rbx+384]{1to16}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+448]
vmovdqu64 zmm10,[rbx+2304]
vmovdqu64 zmm24,[rbx+2048]
kmovq k1,[rbx+448]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2qq ymm6,word ptr [rbx+2240]{1to4}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+128]
vmovdqu64 zmm12,[rbx+1664]
vmovdqu64 zmm17,[rbx+1664]
kmovq k1,[rbx+192]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2dq ymm24{k3},zmm17,{ru-sae}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+128]
vmovdqu64 zmm7,[rbx+960]
vmovdqu64 zmm21,[rbx+512]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtqq2ps ymm14,zmm21
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+192]
vmovdqu64 zmm31,[rbx+1536]
vmovdqu64 zmm25,[rbx+1728]
kmovq k1,[rbx+448]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ps ymm15{k3}{z},zmm25
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm16,[rbx+512]
vmovdqu64 zmm13,[rbx+768]
kmovq k1,[rbx+0]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuqq2ps ymm10,zmmword ptr [rbx+960]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+320]
vmovdqu64 zmm21,[rbx+2176]
kmovq k1,[rbx+128]
kmovq k3,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtph2qq xmm14,xmm21
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+448]
vmovdqu64 zmm8,[rbx+1472]
vmovdqu64 zmm15,[rbx+1216]
kmovq k1,[rbx+320]
kmovq k5,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtps2ph xmm13,xmm8,148
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+384]
vmovdqu64 zmm11,[rbx+1024]
vmovdqu64 zmm16,[rbx+1216]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcvtps2qq ymm21,xmmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+384]
vmovdqu64 zmm12,[rbx+2176]
vmovdqu64 zmm17,[rbx+2304]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtph2psx zmm23,ymm17
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+256]
vmovdqu64 zmm8,[rbx+128]
vmovdqu64 zmm1,[rbx+320]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2pd zmm11,dword ptr [rbx+320]{1to8}
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+192]
vmovdqu64 zmm27,[rbx+1408]
kmovq k1,[rbx+320]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2pd zmm31{k5},ymm27
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+448]
vmovdqu64 zmm1,[rbx+1216]
vmovdqu64 zmm19,[rbx+1344]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtps2ph ymm15{k4},zmm1,43
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+128]
vmovdqu64 zmm29,[rbx+1408]
vmovdqu64 zmm7,[rbx+1280]
kmovq k1,[rbx+192]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2udq xmm21,dword ptr [rbx+1152]{1to4}
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+256]
vmovdqu64 zmm16,[rbx+2368]
vmovdqu64 zmm24,[rbx+2048]
kmovq k1,[rbx+448]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtph2w zmm3{k7},zmm24
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+192]
vmovdqu64 zmm3,[rbx+1216]
vmovdqu64 zmm26,[rbx+1024]
kmovq k1,[rbx+192]
kmovq k6,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm7{k6}{z},dword ptr [rbx+1472]{1to16}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+128]
vmovdqu64 zmm25,[rbx+2176]
vmovdqu64 zmm1,[rbx+2240]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2psx zmm26,word ptr [rbx+2432]{1to16}
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+128]
vmovdqu64 zmm12,[rbx+768]
vmovdqu64 zmm4,[rbx+512]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtqq2pd xmm6{k4},xmm4
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+0]
vmovdqu64 zmm16,[rbx+2432]
vmovdqu64 zmm6,[rbx+2240]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtph2ps zmm23,ymm6
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+384]
vmovdqu64 zmm31,[rbx+256]
vmovdqu64 zmm23,[rbx+256]
kmovq k1,[rbx+192]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtuw2ph zmm10{k3},zmm23,{rz-sae}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+320]
vmovdqu64 zmm9,[rbx+960]
vmovdqu64 zmm31,[rbx+832]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcvtqq2ph xmm6,qword ptr [rbx+512]{1to8}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+192]
vmovdqu64 zmm28,[rbx+1984]
vmovdqu64 zmm26,[rbx+1728]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ps xmm10,xmmword ptr [rbx+1792]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm28,[rbx+1152]
kmovq k1,[rbx+256]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtneps2bf16 ymm9{k4},dword ptr [rbx+1088]{1to16}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+128]
vmovdqu64 zmm4,[rbx+0]
vmovdqu64 zmm21,[rbx+320]
kmovq k1,[rbx+320]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtdq2pd ymm23,xmm21
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+0]
vmovdqu64 zmm14,[rbx+1472]
kmovq k1,[rbx+256]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2udq ymm20{k5}{z},ymm14
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm14,[rbx+1472]
vmovdqu64 zmm25,[rbx+1280]
kmovq k1,[rbx+384]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2udq zmm22,zmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+64]
vmovdqu64 zmm12,[rbx+1664]
vmovdqu64 zmm22,[rbx+1536]
kmovq k1,[rbx+256]
kmovq k6,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtpd2dq ymm0{k6}{z},qword ptr [rbx+1856]{1to8}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+256]
vmovdqu64 zmm4,[rbx+1472]
kmovq k1,[rbx+256]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2dq xmm31{k4},dword ptr [rbx+1408]{1to4}
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+0]
vmovdqu64 zmm4,[rbx+2496]
vmovdqu64 zmm16,[rbx+2240]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtph2udq zmm22{k7}{z},ymmword ptr [rbx+2112]
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+0]
vmovdqu64 zmm21,[rbx+2176]
vmovdqu64 zmm27,[rbx+2176]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtph2uqq zmm24{k7},xmm27
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+448]
vmovdqu64 zmm27,[rbx+1024]
vmovdqu64 zmm20,[rbx+1088]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvttps2dq zmm29,dword ptr [rbx+1344]{1to16}
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+384]
vmovdqu64 zmm1,[rbx+1664]
vmovdqu64 zmm13,[rbx+1984]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvttpd2uqq ymm19{k4},ymmword ptr [rbx+1664]
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+128]
vmovdqu64 zmm6,[rbx+128]
vmovdqu64 zmm1,[rbx+448]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtdq2ps zmm2,zmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+256]
vmovdqu64 zmm5,[rbx+1728]
vmovdqu64 zmm7,[rbx+1792]
kmovq k1,[rbx+192]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2ph xmm6{k6},zmm7
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+0]
vmovdqu64 zmm12,[rbx+1472]
vmovdqu64 zmm17,[rbx+1088]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvttps2qq ymm20,xmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+448]
vmovdqu64 zmm2,[rbx+1216]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2dq xmm18{k5}{z},xmmword ptr [rbx+1088]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+128]
vmovdqu64 zmm27,[rbx+2176]
vmovdqu64 zmm14,[rbx+2496]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2ps ymm28,xmmword ptr [rbx+2368]
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+64]
vmovdqu64 zmm3,[rbx+1216]
vmovdqu64 zmm28,[rbx+1472]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtps2uqq xmm30,xmm28
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+192]
vmovdqu64 zmm10,[rbx+2048]
kmovq k1,[rbx+0]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2ps xmm27{k4},xmm10
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+256]
vmovdqu64 zmm3,[rbx+1280]
vmovdqu64 zmm5,[rbx+1152]
kmovq k1,[rbx+320]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2pd ymm10,dword ptr [rbx+1216]{1to4}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+192]
vmovdqu64 zmm25,[rbx+2240]
vmovdqu64 zmm28,[rbx+2368]
kmovq k1,[rbx+64]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtph2uqq ymm23{k1}{z},xmm28
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+0]
vmovdqu64 zmm20,[rbx+1984]
vmovdqu64 zmm21,[rbx+1856]
kmovq k1,[rbx+64]
kmovq k6,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtpd2ps ymm1,qword ptr [rbx+1984]{1to8}
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+192]
vmovdqu64 zmm20,[rbx+256]
vmovdqu64 zmm29,[rbx+256]
kmovq k1,[rbx+64]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtdq2ps zmm11{k1},zmm29
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+128]
vmovdqu64 zmm12,[rbx+1216]
kmovq k1,[rbx+0]
kmovq k2,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvttps2udq zmm11{k2},zmmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+192]
vmovdqu64 zmm18,[rbx+1280]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvttps2udq xmm30{k5},dword ptr [rbx+1472]{1to4}
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm31,[rbx+1472]
vmovdqu64 zmm12,[rbx+1472]
kmovq k1,[rbx+128]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2udq xmm9{k6},xmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+64]
vmovdqu64 zmm28,[rbx+2432]
kmovq k1,[rbx+128]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2uw xmm24{k3}{z},xmmword ptr [rbx+2304]
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+0]
vmovdqu64 zmm16,[rbx+2240]
vmovdqu64 zmm29,[rbx+2496]
kmovq k1,[rbx+320]
kmovq k5,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtph2w zmm24,zmmword ptr [rbx+2496]
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+384]
vmovdqu64 zmm16,[rbx+320]
vmovdqu64 zmm29,[rbx+448]
kmovq k1,[rbx+384]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtdq2pd zmm17,ymmword ptr [rbx+0]
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+128]
vmovdqu64 zmm3,[rbx+1408]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2udq zmm0{k5},dword ptr [rbx+1088]{1to16}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+384]
vmovdqu64 zmm15,[rbx+2112]
vmovdqu64 zmm22,[rbx+2432]
kmovq k1,[rbx+256]
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtph2w zmm19{k1},zmm22,{rd-sae}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+256]
vmovdqu64 zmm3,[rbx+1088]
vmovdqu64 zmm25,[rbx+1088]
kmovq k1,[rbx+320]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2qq xmm18,xmm25
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+384]
vmovdqu64 zmm23,[rbx+1216]
vmovdqu64 zmm14,[rbx+1408]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2udq zmm16{k5}{z},zmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+0]
vmovdqu64 zmm6,[rbx+1792]
vmovdqu64 zmm13,[rbx+1600]
kmovq k1,[rbx+192]
kmovq k4,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtpd2ph xmm5{k4},xmmword ptr [rbx+1984]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+384]
vmovdqu64 zmm5,[rbx+1792]
kmovq k1,[rbx+0]
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvttpd2udq xmm30{k1}{z},ymmword ptr [rbx+1920]
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+64]
vmovdqu64 zmm22,[rbx+640]
vmovdqu64 zmm18,[rbx+832]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtuqq2ph xmm16{k4},zmm18
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+192]
vmovdqu64 zmm22,[rbx+2048]
vmovdqu64 zmm6,[rbx+2432]
kmovq k1,[rbx+128]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvttph2dq zmm18,word ptr [rbx+2176]{1to16}
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+320]
vmovdqu64 zmm31,[rbx+1536]
vmovdqu64 zmm10,[rbx+1920]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2udq xmm23,ymmword ptr [rbx+1920]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+256]
vmovdqu64 zmm6,[rbx+192]
vmovdqu64 zmm20,[rbx+384]
kmovq k1,[rbx+256]
kmovq k3,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtdq2pd xmm23,xmm20
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+64]
vmovdqu64 zmm7,[rbx+1472]
vmovdqu64 zmm26,[rbx+1344]
kmovq k1,[rbx+256]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2pd ymm25{k1}{z},xmmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+448]
vmovdqu64 zmm4,[rbx+1344]
kmovq k1,[rbx+448]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvttps2uqq xmm10{k6}{z},qword ptr [rbx+1280]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+0]
vmovdqu64 zmm29,[rbx+256]
vmovdqu64 zmm17,[rbx+384]
kmovq k1,[rbx+448]
kmovq k3,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtudq2ps zmm20{k3},dword ptr [rbx+192]{1to16}
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+256]
vmovdqu64 zmm17,[rbx+1472]
vmovdqu64 zmm19,[rbx+1408]
kmovq k1,[rbx+64]
kmovq k7,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtps2udq ymm31{k7},ymmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+192]
vmovdqu64 zmm2,[rbx+1088]
vmovdqu64 zmm22,[rbx+1152]
kmovq k1,[rbx+64]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2dq zmm3{k6},zmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+448]
vmovdqu64 zmm19,[rbx+1280]
vmovdqu64 zmm9,[rbx+1280]
kmovq k1,[rbx+192]
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtps2udq ymm23{k1},dword ptr [rbx+1216]{1to8}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+448]
vmovdqu64 zmm14,[rbx+1664]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvttpd2uqq ymm24,ymm14
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+256]
vmovdqu64 zmm26,[rbx+2432]
kmovq k1,[rbx+64]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2qq xmm21{k7}{z},xmm26
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+192]
vmovdqu64 zmm7,[rbx+1280]
vmovdqu64 zmm26,[rbx+1408]
kmovq k1,[rbx+0]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtps2dq ymm17,ymm26
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+256]
vmovdqu64 zmm24,[rbx+1984]
vmovdqu64 zmm1,[rbx+1984]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2udq ymm30,zmm1
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+192]
vmovdqu64 zmm29,[rbx+2112]
vmovdqu64 zmm17,[rbx+2048]
kmovq k1,[rbx+192]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2pd ymm8{k2}{z},qword ptr [rbx+2176]
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+192]
vmovdqu64 zmm2,[rbx+1024]
vmovdqu64 zmm5,[rbx+1088]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtps2ph ymm13{k4},zmm2,{sae},65
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+0]
vmovdqu64 zmm10,[rbx+384]
vmovdqu64 zmm0,[rbx+384]
kmovq k1,[rbx+320]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtdq2pd zmm25{k6},ymm0
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+384]
vmovdqu64 zmm29,[rbx+576]
kmovq k1,[rbx+64]
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtuqq2pd zmm7,zmm29
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+320]
vmovdqu64 zmm18,[rbx+1024]
vmovdqu64 zmm1,[rbx+1472]
kmovq k1,[rbx+128]
kmovq k6,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtps2qq zmm0{k6}{z},ymm1,{rz-sae}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+384]
vmovdqu64 zmm25,[rbx+1856]
vmovdqu64 zmm4,[rbx+1856]
kmovq k1,[rbx+448]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2uqq zmm22{k7}{z},zmmword ptr [rbx+1728]
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+384]
vmovdqu64 zmm3,[rbx+320]
vmovdqu64 zmm10,[rbx+0]
kmovq k1,[rbx+128]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2pd xmm1,xmm10
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+448]
vmovdqu64 zmm8,[rbx+1408]
kmovq k1,[rbx+384]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtps2pd xmm0,qword ptr [rbx+1280]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+384]
vmovdqu64 zmm0,[rbx+2496]
vmovdqu64 zmm10,[rbx+2112]
kmovq k1,[rbx+448]
kmovq k4,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvttph2uw zmm4,zmmword ptr [rbx+2240]
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+384]
vmovdqu64 zmm24,[rbx+320]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvtdq2ps zmm4,dword ptr [rbx+384]{1to16}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+64]
vmovdqu64 zmm2,[rbx+2368]
vmovdqu64 zmm20,[rbx+2048]
kmovq k1,[rbx+384]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2w zmm18,zmm20
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+320]
vmovdqu64 zmm17,[rbx+2112]
vmovdqu64 zmm16,[rbx+2176]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtph2w zmm18{k2},zmmword ptr [rbx+2048]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+256]
vmovdqu64 zmm3,[rbx+2368]
vmovdqu64 zmm21,[rbx+2496]
kmovq k1,[rbx+192]
kmovq k5,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvttph2udq zmm2{k5},ymm21,{sae}
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+256]
vmovdqu64 zmm16,[rbx+128]
vmovdqu64 zmm2,[rbx+448]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvtdq2ps zmm19,zmm2
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+320]
vmovdqu64 zmm13,[rbx+1664]
vmovdqu64 zmm9,[rbx+1536]
kmovq k1,[rbx+128]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtpd2uqq xmm8{k7},xmm9
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+0]
vmovdqu64 zmm22,[rbx+256]
vmovdqu64 zmm20,[rbx+320]
kmovq k1,[rbx+192]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtdq2ps zmm23,zmm20,{rz-sae}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+0]
vmovdqu64 zmm14,[rbx+768]
vmovdqu64 zmm5,[rbx+832]
kmovq k1,[rbx+384]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtqq2ph xmm12{k4},xmm5
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+320]
vmovdqu64 zmm15,[rbx+320]
vmovdqu64 zmm0,[rbx+256]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2ps zmm25{k7},dword ptr [rbx+128]{1to16}
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+320]
vmovdqu64 zmm4,[rbx+2432]
vmovdqu64 zmm15,[rbx+2048]
kmovq k1,[rbx+192]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2udq xmm12,xmm15
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+128]
vmovdqu64 zmm24,[rbx+1792]
vmovdqu64 zmm31,[rbx+1792]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtpd2uqq ymm9,ymm31
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+256]
vmovdqu64 zmm26,[rbx+2112]
vmovdqu64 zmm15,[rbx+2304]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2dq ymm8{k4},word ptr [rbx+2496]{1to8}
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+448]
vmovdqu64 zmm28,[rbx+1280]
vmovdqu64 zmm27,[rbx+1280]
kmovq k1,[rbx+384]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2uqq zmm17,dword ptr [rbx+1088]{1to8}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+448]
vmovdqu64 zmm7,[rbx+128]
vmovdqu64 zmm27,[rbx+0]
kmovq k1,[rbx+128]
kmovq k7,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtdq2pd zmm4,ymm27
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+0]
vmovdqu64 zmm3,[rbx+64]
vmovdqu64 zmm15,[rbx+256]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2pd ymm23{k2}{z},xmmword ptr [rbx+64]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+0]
vmovdqu64 zmm15,[rbx+1472]
vmovdqu64 zmm24,[rbx+1408]
kmovq k1,[rbx+128]
kmovq k6,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvttps2qq xmm22{k6},xmm24
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+320]
vmovdqu64 zmm17,[rbx+64]
vmovdqu64 zmm5,[rbx+384]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2pd zmm0,ymm5
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+256]
vmovdqu64 zmm10,[rbx+1088]
vmovdqu64 zmm27,[rbx+1280]
kmovq k1,[rbx+64]
kmovq k6,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvttps2udq ymm5{k6},ymmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+0]
vmovdqu64 zmm21,[rbx+448]
kmovq k1,[rbx+320]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtdq2ps xmm18,xmm21
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+0]
vmovdqu64 zmm2,[rbx+960]
vmovdqu64 zmm0,[rbx+896]
kmovq k1,[rbx+64]
kmovq k3,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtqq2ps xmm12{k3},xmm0
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+64]
vmovdqu64 zmm6,[rbx+1728]
vmovdqu64 zmm19,[rbx+1664]
kmovq k1,[rbx+448]
kmovq k6,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvttpd2qq zmm9{k6},zmm19,{sae}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+384]
vmovdqu64 zmm25,[rbx+1664]
vmovdqu64 zmm10,[rbx+1984]
kmovq k1,[rbx+128]
kmovq k5,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtpd2ps ymm0{k5},zmmword ptr [rbx+1600]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+0]
vmovdqu64 zmm2,[rbx+1536]
vmovdqu64 zmm1,[rbx+1536]
kmovq k1,[rbx+320]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtpd2qq zmm18{k3},zmmword ptr [rbx+1728]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+128]
vmovdqu64 zmm12,[rbx+1216]
vmovdqu64 zmm3,[rbx+1408]
kmovq k1,[rbx+192]
kmovq k2,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvttps2dq ymm25,ymmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm23,[rbx+128]
vmovdqu64 zmm15,[rbx+64]
kmovq k1,[rbx+384]
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtdq2pd ymm11,xmm15
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+256]
vmovdqu64 zmm25,[rbx+2112]
vmovdqu64 zmm19,[rbx+2048]
kmovq k1,[rbx+192]
kmovq k3,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvttph2dq zmm29,ymmword ptr [rbx+2304]
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+64]
vmovdqu64 zmm2,[rbx+2176]
vmovdqu64 zmm7,[rbx+2496]
kmovq k1,[rbx+256]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2uqq zmm28{k6}{z},xmm7,{ru-sae}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+384]
vmovdqu64 zmm24,[rbx+512]
vmovdqu64 zmm14,[rbx+640]
kmovq k1,[rbx+128]
kmovq k5,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtuqq2ps ymm18{k5},zmm14,{rn-sae}
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+128]
vmovdqu64 zmm14,[rbx+2432]
vmovdqu64 zmm22,[rbx+2496]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvttph2qq ymm18,word ptr [rbx+2432]{1to4}
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+0]
vmovdqu64 zmm25,[rbx+2176]
vmovdqu64 zmm3,[rbx+2048]
kmovq k1,[rbx+256]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttph2udq ymm4,xmmword ptr [rbx+2496]
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+320]
vmovdqu64 zmm15,[rbx+1472]
vmovdqu64 zmm8,[rbx+1280]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtps2qq ymm12{k2}{z},xmm8
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm19,[rbx+1024]
vmovdqu64 zmm17,[rbx+1344]
kmovq k1,[rbx+448]
kmovq k2,k1
lea rsi,[rdi]
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtps2ph [rsi],ymm19,9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+320]
vmovdqu64 zmm14,[rbx+2304]
vmovdqu64 zmm6,[rbx+2368]
kmovq k1,[rbx+448]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtph2uw zmm3{k4}{z},zmmword ptr [rbx+2432]
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+448]
vmovdqu64 zmm23,[rbx+576]
vmovdqu64 zmm15,[rbx+960]
kmovq k1,[rbx+64]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtqq2pd zmm29,zmm15,{rz-sae}
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+128]
vmovdqu64 zmm22,[rbx+1920]
kmovq k1,[rbx+64]
kmovq k3,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvttpd2udq xmm4,qword ptr [rbx+1728]{1to2}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+448]
vmovdqu64 zmm27,[rbx+1792]
vmovdqu64 zmm28,[rbx+1856]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvtpd2uqq zmm6{k2},zmm28
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+64]
vmovdqu64 zmm7,[rbx+1344]
kmovq k1,[rbx+0]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttps2qq zmm5{k1},ymmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm5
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
.quad 0x8bacd2c461333b2e,0x52aa37ae1f6f0738,0x57b190e6e63ecc25,0x2029123d3d87b282,0x57058761022ed1e7,0xdc902e1699f43b28,0x475422ba892752cb,0xabefc7936bceabbe
.quad 0x8774f98fe493d0cb,0x57dc807d18bbed72,0xfe80797de3c90a,0xff7511ff0526b007,0x803c2c28a911ff35,0x63a53577ff866832,0xafc25a803589001e,0x22ffffffcea43e01
.quad 0xb8a86a5a7e189cdc,0xfa1b8be340057cfd,0x7adfb1f90f544ed0,0xd30520c01c009126,0x0,0x4a439737581d1668,0xebe4af00b816ca38,0x3b65aa44fe563f2e
.quad 0x9af910afff00c50b,0x9eeb80040a0080ff,0x3f4a20c20a19c4b6,0xff1bce002f0e8d75,0x9382910080128000,0xa780a0777976ac02,0xf6705fcd6e686851,0xf6ef13cc6927ff26
.quad 0x6e2b00006fbec369,0xf9100000ffff6a53,0x73cfb8b58000dd9f,0xbd3d80003b138186,0x5b132fcc0000a063,0xbe0380003c7f274b,0xb03da40bfe84b096,0xc53d3c5797860000
.quad 0x2afff958a5ef5805,0x7bff803c97a910dc,0xd85cd8b7b54000eb,0x4c8bf214c564241b,0xf40060feff110945,0xff649bfcffb1ff,0xc10bff797d4698ff,0x28704ee9ff296cae
.quad 0x0,0x7ab91fc49d70de69,0xf3e10006293f1d42,0x0,0x1bbff217a6522a80,0xd21dc2208dca731b,0x74d11047858a670a,0x9124e4746199fa01
.quad 0x63d9c7c0a97a2a07,0x50a72f3c4ee0da72,0x3ccfaf94658e85e6,0xffffffffffffffff,0x38498c6af47bf981,0x2b38bc6d600506c7,0xfaa94daabb6535e2,0xd20bb114792610f2
.quad 0xe4253bedb3d5dc2,0xffffffffef61ea57,0xb1eb32fba3694451,0x35cbd024dd3608,0x35cc5542,0x1e4,0x6160010ac5f29f04,0xa9eb00b1
.quad 0xfffffffffffd42f4,0xb5dc1d759c9c8c82,0x101f4df70,0x763aebb647d2b2ab,0x11eebb140da09,0x25e8d43333,0xd1e498408add11d2,0xfffffffffffffffe
.quad 0xb395064d587a237e,0xfffffffffea46fad,0xdd152d00efc2748d,0xffffffffffffff47,0x48ce733fbd4e6bb,0xfffffffffffffff2,0x20000000000001,0x169
.quad 0x7ff7,0x9b9baccf8ad23d33,0x3c066cf466a0dd4e,0x36ace,0x8db3233e036d3515,0x1c8700d0c6,0x9e726a50fdf01c0,0x0
.quad 0x12651f9c,0x3d0f6e97fea9fad9,0x2a65f54a206,0x659dd5cbb7c7c5f9,0x136231,0x778b6d1d8d22,0x9318397694dcf6fb,0xffffffffffffffec
.quad 0xfffffe7413cde307,0x6e9a694ce5c9911f,0x54635b4550c4ad45,0x3d,0x7d007cfee40257c0,0xb0f79d9f4704fbc3,0x15a3c820a165,0x4867565
.quad 0xffe0,0xa197ff,0x32a9b3c,0x14b2f,0x3d5d9964a5bdf358,0xcbe17b82e0eabb27,0x63e343b,0x20000000000001
.quad 0xd2964,0x6a859f02ba302be9,0x78b215470fd2bf45,0xf3101ceb74d42304,0x428d71fc744cd709,0x467ee4b0eb49b9da,0xfffffdd1e59f9d6c,0x86c6bc9e44da7405
.quad 0x41a6ad0464c00000,0x2423370540c00000,0xc2430000cf000000,0x21980000bf5236ef,0x3f000000c1800000,0xbfc8ccbb3f051a5a,0xc17e0000c22bd7e8,0xc1beab773ec98c39
.quad 0xbec00000c0500000,0x40f8d5db007fffff,0xb9b59e053dba8bd0,0x3dc000003f482d7e,0x8080000080800000,0x4f000000c0efc614,0xc0e64f4347eb6727,0x3ee7521dbfa2c502
.quad 0xbeb800003fc00000,0x800000c1400000,0xffa00001bb6dfb52,0x330000003fc00000,0x40e98000ff7fffff,0x807fffffbfa56317,0x3f8000009ffc0000,0x4ae8b78e80000000
.quad 0x41825380bed3b323,0x3e3c53df,0xcf00000041200000,0x40601834c1808000,0xbdad6afb411c302f,0xc026a3ea3fc00000,0xc351254441660000,0x5f000000bff80000
.quad 0x3e980000bfb80000,0x426800003f000000,0xffc12345bf9c2817,0x3f92ffa43e42c047,0xc0a00000387fc000,0x4140000000000001,0x418df1cc00000000,0x7f81234544a6e22d
.quad 0x3fc000004f800000,0x3f569ac83e500000,0xbf13e6f17f812345,0x42b400007f812345,0x711a2d61c8ae0000,0xc0410fbb3df1e288,0x807fffff80000001,0x5f00000007190b3d
.quad 0xbe000000bf1b25f6,0x7f8123454000810b,0x3ef6d2fa21d78161,0x4f000000ef42c6c1,0xffc123453e600000,0x8a600000b2280000,0x4120346f7a400000,0xc0c8ff06c2b13000
.quad 0xc27e5e9f45b70000,0x424808233ff00000,0x807fffff41500000,0x3dba67ad42fc953f,0xdf000000ff7fffff,0x3fc000003fc00000,0x3fc000003dbdadd8,0x80000000411b235d
.quad 0x40d3b7865cf1f78d,0x404c000000000000,0x8010000000000000,0x407d38a9c22ca7a0,0xccb1c00000000000,0x3fd6800000000000,0x41e0000000000000,0x4014000000000000
.quad 0xbfbfc00000000000,0xa374000000000000,0x6d7cc28f4b2e84c4,0x41f0000000000000,0xc004800000000000,0x404493f90bf4fd34,0xfffffffffffff,0x800fffffffffffff
.quad 0x7ff0000000012345,0x4043800000000000,0x1,0xc05cb97c3ebf7df9,0x3fe9000000000000,0x8000000000000000,0x401c100000000000,0xc052800000000000
.quad 0xda493010fee35678,0xfff0000000000000,0x22d8000000000000,0x3ff8000000000000,0x3fc2ac5ea8c5fd83,0x36a0000000000000,0x10000000000000,0x65ac100000000000
.quad 0x8000000000000000,0x3fc185e1af24468d,0xc037400000000000,0xc1e0000000000000,0xc001000000000000,0xc07737406c61e89d,0x404f000000000000,0x402d93e09f21138a
.quad 0xffefffffffffffff,0xc05f99e261135143,0xc0429aec84c838be,0x8ee62e64f0663e71,0x10000000000000,0xbffdee366860bdb4,0xbf7c325b94409d78,0x7ff0000000000000
.quad 0xc023200000000000,0xbfeb000000000000,0x4004000000000000,0xeb60000000000000,0x7ff8000000000000,0xc0c8000000000000,0x3fd9027021667bb5,0xbfc8a5a321be682b
.quad 0x36a0000000000000,0xc0203a56eae3239c,0x4017000000000000,0xfff8000000012345,0x3f0ff80000000000,0xffefffffffffffff,0xfff8000000012345,0x3fdfee2d0c6fb063
.quad 0xca40ccc3fbffd3cd,0x20407c008001d045,0x2efe4a0052465d9a,0xb1903e0055d07d00,0x5b420400c8084100,0x40046003c002c00,0xaca07d00c4d06d2c,0xd7ee7da4c1f45110
.quad 0x7dc07d1eac00ba50,0xe2400001bc003400,0x43004900bb0130e6,0xcb0afd232d673e00,0x7bff430084007d00,0x840083ff80004100,0x543dc50083ff564d,0x6f8f7e003c004be4
.quad 0x4000c7007d787e00,0x4360c9c0cd92d5c5,0x4000fe01fdc04b05,0x45004500b8e0b645,0x571a95084a409797,0xfe0120050400364b,0xb7200000ccc3ad09,0x1b49c41003080
.quad 0x40007c00d5ab3800,0xd2cab400b055c5c0,0x77b3b73b7bff4e67,0x7e0054f8b50050a7,0x7c004300ce2c5c00,0x4c2e0531d2009109,0xd5774100bc00d2be,0xd180fe56d425c000
.quad 0x80014e00fd23e640,0x4300b040fc00b738,0xd11120c07e004300,0x47ec4d883db08000,0x43004880ecdadf32,0x4540c54046002c00,0xfe0103ffb8f146c7,0xc2704760f0007e00
.quad 0xfd23800184004330,0x7d00b2d4575348e0,0x43007bff62c33e00,0x3ff000032011b98,0x8000af483800468d,0x6fd23e002ca61e54,0x1318057bfba8b,0x30ac3360fcb9b500
.quad 0xfd235400c8207e00,0xfd2358007bfffc00,0x537ffec0bc00b37a,0x630055c0d2001e24,0x576035b23e00be9e,0xbc51fe01ba754500,0x4c20bf00d6c0b580,0x47c7fbfffc003c00
.quad 0xac518001b29bc836,0xb4fdb002c300cf22,0x178bd7a840003b9e,0x7e0047387f704300,0x36cc517a03fffe01,0x4e40c497b0e04000,0xad38bc742ec81500,0x5627fe007d083c00
.bss
.balign 64
out: .zero 19200
hex: .zero 38400
