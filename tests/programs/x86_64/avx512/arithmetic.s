.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm28,[rbx+448]
vmovdqu64 zmm21,[rbx+64]
vmovdqu64 zmm3,[rbx+320]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vdivph zmm28,zmm21,zmm3,{rn-sae}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1344]
vmovdqu64 zmm25,[rbx+1280]
vmovdqu64 zmm20,[rbx+1024]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vscalefpd xmm14,xmm25,xmm20
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+0]
vmovdqu64 zmm5,[rbx+256]
vmovdqu64 zmm11,[rbx+192]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vaddph zmm17{k5},zmm5,word ptr [rbx+64]{1to32}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+384]
vmovdqu64 zmm20,[rbx+0]
vmovdqu64 zmm24,[rbx+0]
kmovq k1,[rbx+512]
kmovq k2,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vdivph ymm3,ymm20,ymmword ptr [rbx+128]
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+384]
vmovdqu64 zmm0,[rbx+448]
vmovdqu64 zmm20,[rbx+64]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminph zmm26,zmm0,zmmword ptr [rbx+384]
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+896]
vmovdqu64 zmm6,[rbx+0]
vmovdqu64 zmm28,[rbx+128]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpph xmm26,xmm28
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+1472]
vmovdqu64 zmm16,[rbx+1472]
vmovdqu64 zmm2,[rbx+1216]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vrangepd zmm21{k2},zmm16,zmm2,{sae},35
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+512]
vmovdqu64 zmm20,[rbx+1152]
vmovdqu64 zmm0,[rbx+1216]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtpd ymm29,ymmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+1728]
vmovdqu64 zmm18,[rbx+1984]
vmovdqu64 zmm10,[rbx+1664]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubps zmm0,zmm18,dword ptr [rbx+1920]{1to16}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+704]
vmovdqu64 zmm12,[rbx+1536]
vmovdqu64 zmm28,[rbx+1920]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ps ymm19{k1},ymmword ptr [rbx+1600]
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+704]
vmovdqu64 zmm20,[rbx+1856]
vmovdqu64 zmm29,[rbx+1600]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpps zmm31,zmm29
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1984]
vmovdqu64 zmm31,[rbx+1536]
vmovdqu64 zmm20,[rbx+1728]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vminps zmm9{k2},zmm31,zmmword ptr [rbx+1600]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+960]
vmovdqu64 zmm6,[rbx+1920]
vmovdqu64 zmm3,[rbx+1856]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vsqrtps ymm17{k7}{z},ymmword ptr [rbx+1920]
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+1536]
vmovdqu64 zmm16,[rbx+1600]
vmovdqu64 zmm25,[rbx+1728]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vmulps zmm20,zmm16,zmm25
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+896]
vmovdqu64 zmm13,[rbx+128]
vmovdqu64 zmm27,[rbx+128]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantph zmm26{k7},word ptr [rbx+320]{1to32},54
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+1920]
vmovdqu64 zmm4,[rbx+1600]
vmovdqu64 zmm6,[rbx+1600]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vaddps xmm31{k7}{z},xmm4,dword ptr [rbx+1664]{1to4}
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+192]
vmovdqu64 zmm3,[rbx+192]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vscalefph xmm0,xmm3,xmmword ptr [rbx+64]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+1856]
vmovdqu64 zmm18,[rbx+1856]
vmovdqu64 zmm10,[rbx+1856]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubps ymm26{k3},ymm18,ymm10
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+576]
vmovdqu64 zmm3,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vgetmantpd zmm6,zmmword ptr [rbx+1344],188
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+832]
vmovdqu64 zmm1,[rbx+192]
vmovdqu64 zmm16,[rbx+192]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vrndscaleph zmm23,word ptr [rbx+320]{1to32},100
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+0]
vmovdqu64 zmm21,[rbx+64]
vmovdqu64 zmm13,[rbx+0]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vminph zmm9{k5},zmm21,zmm13
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+576]
vmovdqu64 zmm29,[rbx+1344]
vmovdqu64 zmm25,[rbx+1472]
kmovq k1,[rbx+704]
kmovq k4,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vsqrtpd zmm17,zmm25
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+1792]
vmovdqu64 zmm28,[rbx+1728]
vmovdqu64 zmm21,[rbx+1920]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminps zmm15{k4},zmm28,zmm21
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+320]
vmovdqu64 zmm5,[rbx+384]
vmovdqu64 zmm14,[rbx+256]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivph ymm21{k6}{z},ymm5,word ptr [rbx+448]{1to16}
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1280]
vmovdqu64 zmm8,[rbx+1088]
vmovdqu64 zmm28,[rbx+1408]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vminpd xmm6{k7},xmm8,qword ptr [rbx+1408]{1to2}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+1792]
vmovdqu64 zmm0,[rbx+1856]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminps zmm27,zmm27,dword ptr [rbx+1792]{1to16}
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1536]
vmovdqu64 zmm8,[rbx+1600]
vmovdqu64 zmm21,[rbx+1984]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangeps zmm28,zmm8,dword ptr [rbx+1536]{1to16},195
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+512]
vmovdqu64 zmm26,[rbx+1600]
vmovdqu64 zmm2,[rbx+1984]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vsqrtps zmm16{k2},zmm2,{rz-sae}
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+512]
vmovdqu64 zmm20,[rbx+64]
vmovdqu64 zmm7,[rbx+64]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscaleph xmm1{k7},xmm7,110
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1792]
vmovdqu64 zmm15,[rbx+1792]
vmovdqu64 zmm8,[rbx+1792]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vminps ymm10,ymm15,dword ptr [rbx+1728]{1to8}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1472]
vmovdqu64 zmm20,[rbx+1216]
vmovdqu64 zmm15,[rbx+1280]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vscalefpd zmm7,zmm20,zmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+192]
vmovdqu64 zmm3,[rbx+128]
vmovdqu64 zmm14,[rbx+64]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vdivph zmm29,zmm3,zmm14
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1856]
vmovdqu64 zmm23,[rbx+1792]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vaddps xmm6{k3}{z},xmm23,xmmword ptr [rbx+1728]
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+704]
vmovdqu64 zmm25,[rbx+1216]
vmovdqu64 zmm14,[rbx+1216]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vrsqrt14pd zmm2{k6}{z},zmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+1024]
vmovdqu64 zmm5,[rbx+1088]
vmovdqu64 zmm10,[rbx+1216]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vrangepd zmm31,zmm5,qword ptr [rbx+1024]{1to8},193
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm0,[rbx+448]
vmovdqu64 zmm22,[rbx+384]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vdivph ymm9,ymm0,word ptr [rbx+320]{1to16}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+896]
vmovdqu64 zmm1,[rbx+1856]
vmovdqu64 zmm25,[rbx+1728]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscaleps zmm12{k2},zmm25,62
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+1472]
vmovdqu64 zmm22,[rbx+1088]
vmovdqu64 zmm13,[rbx+1216]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vmulpd xmm24,xmm22,xmm13
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+768]
vmovdqu64 zmm5,[rbx+128]
vmovdqu64 zmm27,[rbx+448]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vsqrtph zmm2,word ptr [rbx+64]{1to32}
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+256]
vmovdqu64 zmm5,[rbx+320]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxph ymm18{k5}{z},ymm18,ymm5
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+0]
vmovdqu64 zmm24,[rbx+256]
vmovdqu64 zmm20,[rbx+448]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminph zmm15,zmm24,zmm20
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+512]
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm9,[rbx+320]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcpph xmm20,xmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+512]
vmovdqu64 zmm14,[rbx+1664]
vmovdqu64 zmm19,[rbx+1984]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14ps xmm9{k2},xmm19
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+1280]
vmovdqu64 zmm7,[rbx+1152]
vmovdqu64 zmm8,[rbx+1216]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulpd xmm23{k1},xmm7,xmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+640]
vmovdqu64 zmm20,[rbx+1984]
vmovdqu64 zmm11,[rbx+1600]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreduceps xmm8{k1},xmm11,234
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1600]
vmovdqu64 zmm28,[rbx+1792]
vmovdqu64 zmm26,[rbx+1792]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vmaxps ymm16{k3},ymm28,dword ptr [rbx+1600]{1to8}
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+768]
vmovdqu64 zmm27,[rbx+384]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vgetmantph zmm9,zmm18,248
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+320]
vmovdqu64 zmm18,[rbx+0]
vmovdqu64 zmm3,[rbx+192]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxph zmm24{k1},zmm18,word ptr [rbx+320]{1to32}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+640]
vmovdqu64 zmm2,[rbx+64]
kmovq k1,[rbx+576]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vreduceph zmm6{k3}{z},word ptr [rbx+0]{1to32},109
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+1600]
vmovdqu64 zmm22,[rbx+1536]
vmovdqu64 zmm31,[rbx+896]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfixupimmps zmm19,zmm22,zmm31,63
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1152]
vmovdqu64 zmm22,[rbx+1280]
vmovdqu64 zmm2,[rbx+1216]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubpd ymm11,ymm22,ymm2
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+512]
vmovdqu64 zmm31,[rbx+1024]
vmovdqu64 zmm4,[rbx+1024]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreducepd zmm20{k1},zmm4,76
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1664]
vmovdqu64 zmm11,[rbx+1920]
vmovdqu64 zmm7,[rbx+1728]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vminps ymm10{k5},ymm11,ymm7
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1920]
vmovdqu64 zmm14,[rbx+1664]
vmovdqu64 zmm19,[rbx+1536]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivps zmm7{k1}{z},zmm14,zmm19,{rd-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+640]
vmovdqu64 zmm5,[rbx+1728]
vmovdqu64 zmm28,[rbx+1664]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vreduceps zmm20,zmm28,233
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1216]
vmovdqu64 zmm4,[rbx+1344]
vmovdqu64 zmm2,[rbx+1216]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivpd ymm9{k4},ymm4,qword ptr [rbx+1152]{1to4}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+448]
vmovdqu64 zmm30,[rbx+384]
vmovdqu64 zmm27,[rbx+384]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vscalefph zmm31,zmm30,zmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+576]
vmovdqu64 zmm18,[rbx+1472]
vmovdqu64 zmm25,[rbx+1408]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14pd ymm2,ymmword ptr [rbx+1280]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+1728]
vmovdqu64 zmm11,[rbx+1728]
vmovdqu64 zmm26,[rbx+1920]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vdivps xmm8{k7}{z},xmm11,dword ptr [rbx+1984]{1to4}
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+768]
vmovdqu64 zmm7,[rbx+1152]
vmovdqu64 zmm11,[rbx+1088]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vrcp14pd zmm16,zmmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+832]
vmovdqu64 zmm18,[rbx+1792]
vmovdqu64 zmm9,[rbx+1792]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ps ymm24,dword ptr [rbx+1728]{1to8}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+896]
vmovdqu64 zmm23,[rbx+1536]
vmovdqu64 zmm31,[rbx+1600]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vrcp14ps zmm12,zmmword ptr [rbx+1792]
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1408]
vmovdqu64 zmm28,[rbx+1344]
vmovdqu64 zmm1,[rbx+1408]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vmulpd zmm11{k5},zmm28,zmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1792]
vmovdqu64 zmm19,[rbx+1600]
vmovdqu64 zmm6,[rbx+1600]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vmulps zmm30{k5}{z},zmm19,zmm6
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+768]
vmovdqu64 zmm0,[rbx+448]
vmovdqu64 zmm15,[rbx+384]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vgetmantph xmm7{k2},word ptr [rbx+192]{1to8},237
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+128]
vmovdqu64 zmm7,[rbx+384]
vmovdqu64 zmm30,[rbx+448]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefph xmm18{k7},xmm7,xmm30
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+640]
vmovdqu64 zmm16,[rbx+1472]
vmovdqu64 zmm7,[rbx+1152]
kmovq k1,[rbx+576]
kmovq k4,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vsqrtpd ymm1,qword ptr [rbx+1152]{1to4}
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm20,[rbx+384]
vmovdqu64 zmm14,[rbx+0]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vdivph ymm22,ymm20,word ptr [rbx+384]{1to16}
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+1472]
vmovdqu64 zmm21,[rbx+1216]
vmovdqu64 zmm30,[rbx+1152]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubpd zmm31,zmm21,zmm30
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+896]
vmovdqu64 zmm26,[rbx+128]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantph xmm25{k7},xmmword ptr [rbx+128],213
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1920]
vmovdqu64 zmm20,[rbx+1600]
vmovdqu64 zmm31,[rbx+1984]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangeps ymm30,ymm20,ymm31,69
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+1408]
vmovdqu64 zmm23,[rbx+1344]
vmovdqu64 zmm27,[rbx+1024]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vaddpd xmm19,xmm23,xmmword ptr [rbx+1152]
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+512]
vmovdqu64 zmm22,[rbx+384]
vmovdqu64 zmm4,[rbx+192]
kmovq k1,[rbx+512]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrtph zmm10{k2}{z},zmmword ptr [rbx+384]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1728]
vmovdqu64 zmm4,[rbx+1920]
vmovdqu64 zmm10,[rbx+1856]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivps xmm2,xmm4,xmm10
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1920]
vmovdqu64 zmm29,[rbx+1728]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulps ymm6,ymm6,ymm29
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1088]
vmovdqu64 zmm30,[rbx+1088]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefpd zmm6,zmm6,qword ptr [rbx+1216]{1to8}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+960]
vmovdqu64 zmm30,[rbx+1728]
vmovdqu64 zmm24,[rbx+1600]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vrsqrt14ps xmm1{k1}{z},xmmword ptr [rbx+1984]
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1152]
vmovdqu64 zmm21,[rbx+1472]
vmovdqu64 zmm24,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivpd zmm14{k6},zmm21,zmm24,{rz-sae}
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1536]
vmovdqu64 zmm22,[rbx+1664]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vaddps zmm30,zmm30,zmm22,{rn-sae}
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1024]
vmovdqu64 zmm27,[rbx+1088]
vmovdqu64 zmm15,[rbx+896]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfixupimmpd xmm9,xmm27,xmm15,255
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+832]
vmovdqu64 zmm13,[rbx+1536]
vmovdqu64 zmm8,[rbx+1792]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14ps xmm11,xmmword ptr [rbx+1536]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+960]
vmovdqu64 zmm7,[rbx+1664]
vmovdqu64 zmm22,[rbx+1984]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vgetexpps ymm3{k2},ymm22
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+832]
vmovdqu64 zmm18,[rbx+1088]
vmovdqu64 zmm13,[rbx+1088]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vrcp14pd xmm10{k6},xmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+768]
vmovdqu64 zmm20,[rbx+128]
vmovdqu64 zmm31,[rbx+128]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcpph zmm23,zmm31
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+64]
vmovdqu64 zmm16,[rbx+64]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefph ymm18,ymm18,ymmword ptr [rbx+384]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+1920]
vmovdqu64 zmm18,[rbx+1600]
vmovdqu64 zmm14,[rbx+1792]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vmaxps xmm26{k4},xmm18,xmm14
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+320]
vmovdqu64 zmm17,[rbx+448]
vmovdqu64 zmm11,[rbx+448]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vaddph xmm27{k5}{z},xmm17,xmmword ptr [rbx+256]
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+960]
vmovdqu64 zmm4,[rbx+1024]
vmovdqu64 zmm19,[rbx+1472]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14pd zmm28{k1}{z},zmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+896]
vmovdqu64 zmm25,[rbx+1920]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpps zmm10,zmm25
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+832]
vmovdqu64 zmm23,[rbx+1920]
vmovdqu64 zmm7,[rbx+1792]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreduceps zmm4{k2}{z},dword ptr [rbx+1728]{1to16},103
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1024]
vmovdqu64 zmm6,[rbx+1472]
vmovdqu64 zmm4,[rbx+1344]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vaddpd xmm7,xmm6,xmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+384]
vmovdqu64 zmm6,[rbx+64]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulph zmm12,zmm12,word ptr [rbx+256]{1to32}
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm17,[rbx+128]
vmovdqu64 zmm1,[rbx+256]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vdivph zmm31{k1},zmm17,zmmword ptr [rbx+0]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1280]
vmovdqu64 zmm13,[rbx+1472]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminpd zmm16,zmm13,zmmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+576]
vmovdqu64 zmm24,[rbx+1152]
vmovdqu64 zmm25,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vrndscalepd ymm5,ymm25,171
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+704]
vmovdqu64 zmm26,[rbx+1088]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vreducepd zmm14,zmm26,{sae},169
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+704]
vmovdqu64 zmm6,[rbx+1600]
vmovdqu64 zmm8,[rbx+1792]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vrcp14ps zmm28,zmm8
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+832]
vmovdqu64 zmm4,[rbx+128]
vmovdqu64 zmm21,[rbx+192]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vreduceph zmm11,zmm21,{sae},223
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+832]
vmovdqu64 zmm5,[rbx+1856]
vmovdqu64 zmm3,[rbx+1856]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreduceps zmm13,dword ptr [rbx+1728]{1to16},6
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1792]
vmovdqu64 zmm8,[rbx+1792]
vmovdqu64 zmm31,[rbx+1984]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminps zmm28{k7},zmm8,zmm31,{sae}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+576]
vmovdqu64 zmm25,[rbx+1280]
vmovdqu64 zmm21,[rbx+1280]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vrcp14pd zmm12,zmm21
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+896]
vmovdqu64 zmm30,[rbx+1408]
vmovdqu64 zmm23,[rbx+1152]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexppd ymm8{k3}{z},ymmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+768]
vmovdqu64 zmm20,[rbx+192]
vmovdqu64 zmm1,[rbx+192]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vsqrtph zmm18{k2}{z},zmmword ptr [rbx+256]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+832]
vmovdqu64 zmm16,[rbx+1216]
vmovdqu64 zmm11,[rbx+1088]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vrsqrt14pd ymm14,ymmword ptr [rbx+1344]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+832]
vmovdqu64 zmm31,[rbx+1664]
vmovdqu64 zmm7,[rbx+1536]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpps ymm17{k3}{z},ymm7
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+768]
vmovdqu64 zmm26,[rbx+1344]
vmovdqu64 zmm9,[rbx+1472]
kmovq k1,[rbx+704]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vrcp14pd ymm28{k4},qword ptr [rbx+1152]{1to4}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1664]
vmovdqu64 zmm6,[rbx+1920]
vmovdqu64 zmm3,[rbx+1984]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulps ymm10{k6},ymm6,ymm3
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+384]
vmovdqu64 zmm26,[rbx+320]
vmovdqu64 zmm23,[rbx+256]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vmaxph zmm20,zmm26,zmmword ptr [rbx+384]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+512]
vmovdqu64 zmm28,[rbx+1088]
vmovdqu64 zmm8,[rbx+1152]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vsqrtpd ymm7{k2},ymm8
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+896]
vmovdqu64 zmm19,[rbx+1088]
vmovdqu64 zmm13,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vgetmantpd xmm25{k6},xmmword ptr [rbx+1216],207
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+832]
vmovdqu64 zmm27,[rbx+1408]
vmovdqu64 zmm10,[rbx+1472]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vgetmantpd zmm11,qword ptr [rbx+1344]{1to8},216
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+1536]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangeps zmm21{k6},zmm21,zmmword ptr [rbx+1920],57
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+576]
vmovdqu64 zmm20,[rbx+1088]
vmovdqu64 zmm26,[rbx+1088]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vrsqrt14pd zmm12,zmm26
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+704]
vmovdqu64 zmm13,[rbx+0]
vmovdqu64 zmm16,[rbx+256]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcpph zmm0{k6}{z},zmm16
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+384]
vmovdqu64 zmm3,[rbx+192]
kmovq k1,[rbx+576]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxph zmm28{k4},zmm28,word ptr [rbx+256]{1to32}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+1664]
vmovdqu64 zmm20,[rbx+1856]
vmovdqu64 zmm8,[rbx+1728]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubps zmm26{k3},zmm20,zmm8,{rn-sae}
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1088]
vmovdqu64 zmm1,[rbx+1088]
vmovdqu64 zmm31,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubpd zmm7,zmm1,zmm31,{ru-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+256]
vmovdqu64 zmm13,[rbx+320]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefph ymm6,ymm6,ymm13
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+1152]
vmovdqu64 zmm16,[rbx+1152]
vmovdqu64 zmm12,[rbx+1088]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangepd zmm19{k1},zmm16,zmm12,79
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1216]
vmovdqu64 zmm7,[rbx+1088]
vmovdqu64 zmm6,[rbx+1024]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vminpd ymm16{k5},ymm7,ymmword ptr [rbx+1280]
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+192]
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm13,[rbx+192]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vmaxph zmm6,zmm9,zmm13
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+576]
vmovdqu64 zmm2,[rbx+1536]
vmovdqu64 zmm6,[rbx+1664]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ps zmm10{k2},zmm6
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+1920]
vmovdqu64 zmm4,[rbx+1984]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vscalefps ymm12,ymm4,ymmword ptr [rbx+1600]
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+640]
vmovdqu64 zmm7,[rbx+128]
vmovdqu64 zmm17,[rbx+448]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vrsqrtph xmm16,xmm17
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+768]
vmovdqu64 zmm2,[rbx+192]
vmovdqu64 zmm5,[rbx+320]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscaleph zmm30,zmmword ptr [rbx+384],45
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+768]
vmovdqu64 zmm1,[rbx+1600]
vmovdqu64 zmm10,[rbx+1984]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vreduceps xmm12,xmmword ptr [rbx+1600],42
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+960]
vmovdqu64 zmm13,[rbx+64]
vmovdqu64 zmm12,[rbx+64]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpph xmm19,xmm12
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1728]
vmovdqu64 zmm7,[rbx+1920]
vmovdqu64 zmm4,[rbx+1856]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vscalefps ymm28{k2},ymm7,dword ptr [rbx+1792]{1to8}
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+192]
vmovdqu64 zmm2,[rbx+448]
vmovdqu64 zmm5,[rbx+384]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulph xmm25,xmm2,xmmword ptr [rbx+320]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+704]
vmovdqu64 zmm24,[rbx+320]
vmovdqu64 zmm13,[rbx+192]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscaleph zmm26{k5},word ptr [rbx+64]{1to32},163
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1088]
vmovdqu64 zmm31,[rbx+1088]
vmovdqu64 zmm18,[rbx+1152]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vmaxpd zmm25,zmm31,zmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1024]
vmovdqu64 zmm1,[rbx+1344]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vrangepd zmm28{k5}{z},zmm28,zmmword ptr [rbx+1152],59
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1280]
vmovdqu64 zmm4,[rbx+1344]
vmovdqu64 zmm18,[rbx+1152]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulpd xmm13{k5}{z},xmm4,xmmword ptr [rbx+1024]
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+448]
vmovdqu64 zmm20,[rbx+256]
vmovdqu64 zmm6,[rbx+448]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxph xmm25{k1},xmm20,xmm6
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1600]
vmovdqu64 zmm15,[rbx+1600]
vmovdqu64 zmm19,[rbx+1536]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vminps xmm25{k6},xmm15,xmmword ptr [rbx+1536]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+1344]
vmovdqu64 zmm13,[rbx+1088]
vmovdqu64 zmm28,[rbx+1152]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivpd xmm21,xmm13,xmm28
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+1856]
vmovdqu64 zmm22,[rbx+1792]
vmovdqu64 zmm31,[rbx+1600]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefps zmm3,zmm22,zmmword ptr [rbx+1536]
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1728]
vmovdqu64 zmm23,[rbx+1984]
vmovdqu64 zmm11,[rbx+1728]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vsubps ymm2,ymm23,ymmword ptr [rbx+1664]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+512]
vmovdqu64 zmm12,[rbx+256]
vmovdqu64 zmm26,[rbx+256]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantph xmm28{k5},xmmword ptr [rbx+448],91
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+384]
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm28,[rbx+128]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vmaxph zmm4{k5},zmm29,word ptr [rbx+192]{1to32}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+768]
vmovdqu64 zmm13,[rbx+320]
vmovdqu64 zmm29,[rbx+320]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vrndscaleph zmm6{k2},zmmword ptr [rbx+448],112
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+960]
vmovdqu64 zmm2,[rbx+1920]
vmovdqu64 zmm22,[rbx+1856]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vsqrtps zmm9{k7}{z},zmm22,{rz-sae}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+576]
vmovdqu64 zmm7,[rbx+256]
vmovdqu64 zmm19,[rbx+192]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vrndscaleph ymm12{k5},word ptr [rbx+320]{1to16},192
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+640]
vmovdqu64 zmm19,[rbx+1280]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexppd zmm9,qword ptr [rbx+1472]{1to8}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+1088]
vmovdqu64 zmm31,[rbx+1024]
vmovdqu64 zmm19,[rbx+1280]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vdivpd zmm27{k5},zmm31,qword ptr [rbx+1408]{1to8}
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+1792]
vmovdqu64 zmm24,[rbx+1728]
vmovdqu64 zmm14,[rbx+1728]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubps xmm23{k2}{z},xmm24,xmmword ptr [rbx+1792]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+704]
vmovdqu64 zmm1,[rbx+448]
vmovdqu64 zmm15,[rbx+384]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vrndscaleph zmm10{k3}{z},zmm15,125
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+960]
vmovdqu64 zmm16,[rbx+1152]
vmovdqu64 zmm28,[rbx+1280]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexppd ymm5{k1}{z},ymmword ptr [rbx+1088]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1024]
vmovdqu64 zmm30,[rbx+1088]
vmovdqu64 zmm21,[rbx+1152]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vdivpd zmm2,zmm30,zmmword ptr [rbx+1216]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1920]
vmovdqu64 zmm7,[rbx+1920]
vmovdqu64 zmm26,[rbx+1600]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vaddps zmm14,zmm7,zmm26,{rd-sae}
vmovdqu64 [rdi],zmm14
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
.quad 0x5200c42030c03174,0x33797e0068e08001,0xb91a0001d2d7ccc5,0xcb8d31a43562b983,0x7e0040001e007e00,0x4100d151fb4283ff,0x80004100c22efd23,0xb745cd5b3800350f
.quad 0xb51c03ff7d00fc00,0x4084381045004400,0xfd8035a075d23d41,0xbc00ac387c0017cc,0xb7332e071087b244,0x3d80a2003800c333,0xc4003e08fd76abde,0xb9e084005600bfa7
.quad 0x32000001bc007e00,0x4a294b68f620490f,0x9a597200b1a5388e,0xeb1e38fb000057c0,0x9f003e0044054700,0xc44c4945d6bc7d00,0xf8724300c7053800,0x800147007dd9df1a
.quad 0xcec0380039b03fb5,0xb3f62fecd5a4beb0,0x45005b10563f4500,0x5fb0fcdb4b033e00,0x38b815083400fbff,0x493648a85600b9a0,0x380022faea00c584,0xaefb300003ffba5b
.quad 0x33f63e00cfcd3f27,0x8000d5417bffad7c,0xfe013a00481f403f,0xc969b0b333d0b868,0xb7cb41f6fe01bb10,0x9bf4d055c580d71d,0xba00b1ae4500ccd0,0x40d3d2002d3003ff
.quad 0x3e003b6580004349,0xae7ac60e7c00dfa3,0xc880d440fe013217,0xb300d08740002300,0x3dc5407080009830,0xfe015510fc003e80,0x570b76004500571f,0xd600423c4880b9e2
.quad 0xee66c41a3e005300,0xad00cf40309f2e24,0xc94372807cd157f3,0x3c0004000d30fbff,0x814f41003a3dfbff,0xdc263800b544c452,0x4000bfc90f900400,0x41c04ac34de0fa00
.quad 0x5e89cf25bb50b180,0x7ca1648fd5a4fe01,0x3e20268040003c00,0xea805a40cd343800,0xc0008400b42e0001,0x4600b200ac21fbff,0x31d5c908b6004a38,0x7c0043004f786c40
.quad 0x8000c23a5428521a,0x8000c869ad63ffff,0x80009e807c1a6684,0xeb07ffff9f3ad541,0x602757cde65f6601,0x49bfffff1b38a181,0x7ed3798e698d42e9,0xea13000080007446
.quad 0xbc8e69a5fc27b582,0xf1a5be9bf9debf3f,0xcf2b9ab2ffffcfbe,0x11d1aba56208f698,0x800085fbffffaafc,0x4e2af680657f4308,0x2da493f8ffff0000,0x699fe8b441731457
.quad 0x6388899e88985a14,0xb9ee800085026cbc,0x7687800080006ba0,0xc2930313883b8000,0x7383373807c11f7c,0x8000e836b10bffff,0xdcb86dc9aa5139bf,0x63c22699b6870d64
.quad 0x14fbffffbf7c0000,0x659400006a4e16c6,0x76c6000012170000,0xd91f50f380368cbc,0xa1b0c323250cffff,0x859fa5cb0000035d,0x6ebf7b6941711906,0x6b50ffff7a0d2553
.quad 0xe2051355ecc685,0x152cd78226b334ce,0xffffffffffffffff,0xffffffffffffffff,0xffffffffffffffff,0x8974397e6cbd538d,0x0,0xd7498cbb9d754f7d
.quad 0xdb9adfaa22bc6aff,0x1d3700d852320a15,0xde8c9ecdbe008a3d,0x18d5b6000045007d,0xedffb5f288ff80f9,0xff8007d9e8ae80,0xfbb7004400ff17ff,0xcd4a80654fefdd46
.quad 0xffffffffffffffff,0x554dfd8254ccb082,0x1560c31184ccc212,0x25930b3f10221927,0x8000000000000000,0xb6abccbc13d4ee74,0x8570486a983ccc6c,0x5db218216214c63e
.quad 0xc8533b37b048f9d7,0x37515ecd80000000,0x83c69b66,0xb0b0c83100000000,0xf412acb400000000,0x8c81579000000000,0x7e62367e434623da,0x67b573d8af95d4a7
.quad 0x402baf0286c1165c,0x7ff0000000012345,0xc0baaa64856a7046,0xf562000000000000,0x3ff0000000000000,0xc1e0000000000000,0xc01ee4f4982c2d5d,0xc12fdebe97596c33
.quad 0x3fb5dce5a631620d,0x3fcd11350642372c,0xc1e0000000000000,0x43f0000000000000,0xc0424ca877a91829,0x3ffde00000000000,0xc058000000000000,0x41e0000000000000
.quad 0xc022aa7e26b8b6e8,0x3fe50992ba936908,0xc03879ac3a5acdad,0xfff8000000012345,0xfff8000000012345,0xfff0000000000000,0x3fe5fd133a89ced0,0xc048000000000000
.quad 0xcc7f45509edfc159,0xc0351d11fcea293f,0xc0068841244c5374,0x404ecbe536a308ec,0x7fefffffffffffff,0x402c000000000000,0x409085ac54be3a78,0x4003100000000000
.quad 0x3fc09d28449deee2,0xa124416ea6aeceb,0xc0530a35802cf7cf,0x3fd0000000000000,0x4045d8c835e31bc4,0xa9d2a8c047833444,0x3fc8000000000000,0x43e0000000000000
.quad 0xfff8000000012345,0xc00ed2c8f4cdd13a,0xc046c00000000000,0xbfea10d8afd4bf19,0xbfcf000000000000,0xbfd3e3d125aa3ef0,0xc03fbb2cadd52411,0xc050800000000000
.quad 0xd2ae27e236b3e8e0,0xbfce1c958dd9b136,0x5d85000000000000,0x7fefffffffffffff,0xc008000000000000,0xfffffffffffff,0x400f800000000000,0x3fbbf9a2ddf145a2
.quad 0x41f0000000000000,0xc007121d98a31462,0xbf70724331090f2e,0x3ff0000000000000,0x3fdd49febce63305,0x405a000000000000,0x3fccbb481106ba9d,0x8000000000000001
.quad 0x7fc0000049c38000,0xc1ba00003f8fe5cc,0xbfa8a0d100000000,0xc2164bed41a820fd,0x4f80000041c5ad6b,0xc1ddc7c4ffa00001,0x13e780000,0xf02ca9fa00000001
.quad 0x3c0c000003400000,0x13dd2e75d,0xffc1234533000000,0x3fc2ad09007fffff,0x3e26a752bdb71ec2,0xc70f23e800000001,0x7f7fffff5f000000,0x8080000080800000
.quad 0x3fdc00003f4cd24e,0x4284b027ff800000,0x800000807fffff,0x80800000c12c0000,0xdf000000c056c7cd,0xc0500000c2efe049,0xc2e80000409df616,0xbf8000007fc00000
.quad 0xbdd9d4a740988e85,0x3eac0000bf400000,0xbfbc000040c00000,0x15400000387fc000,0x3e780000bf800000,0xc243645d3f3829f6,0x4000000000000000,0xca8fc9373ea80000
.quad 0x4ba0dd54,0x477fe000c23c054b,0x49228000f1980000,0x7f8123453e200000,0xf7c2238bbfa80000,0x7fffffbef80000,0xc1b0fe0c1c200000,0xbfe38f45c1a77cba
.quad 0xffa00001c2e00000,0x307000003f2c0000,0xc7800000bffa0000,0xc19059637fc00000,0x7f800000c14c0000,0xbf98ea4141c239dd,0x477fe0003e593b4b,0xbabd9cc8c2dd8e84
.quad 0xbed58db0bedda84b,0xffc123453f7eab72,0x1ff7fffff,0x3f6380003fb328ac,0x3d8d80007f800000,0x3e4000003f800000,0x5f0000003f700000,0x4f00000047600000
.quad 0xff7fffff42680000,0xc2c0000041e00000,0x4084d1bec0300000,0xc183185a7f7fffff,0xffa00001be57fd5c,0x3e6bc19c807fffff,0xbed60b8c80000001,0xbd3580004b500000
.bss
.balign 64
out: .zero 19200
hex: .zero 38400
