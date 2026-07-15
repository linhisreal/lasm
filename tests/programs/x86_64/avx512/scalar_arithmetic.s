.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm5,[rbx+320]
vmovdqu64 zmm22,[rbx+448]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsd xmm31,xmm5,xmm22
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+448]
vmovdqu64 zmm5,[rbx+0]
vmovdqu64 zmm12,[rbx+192]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14sd xmm25{k1}{z},xmm5,xmm12
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1152]
vmovdqu64 zmm28,[rbx+1280]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vsubsh xmm7{k4},xmm7,xmm28
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+64]
vmovdqu64 zmm20,[rbx+192]
vmovdqu64 zmm9,[rbx+64]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsd xmm13{k3},xmm20,xmm9
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1600]
vmovdqu64 zmm3,[rbx+1920]
vmovdqu64 zmm18,[rbx+1664]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpss xmm6,xmm3,xmm18,{sae}
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1664]
vmovdqu64 zmm10,[rbx+1664]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ss xmm2{k6},xmm10,xmm10
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+448]
vmovdqu64 zmm6,[rbx+384]
vmovdqu64 zmm23,[rbx+0]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vsubsd xmm5{k2}{z},xmm6,xmm23
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+512]
vmovdqu64 zmm30,[rbx+832]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfixupimmss xmm21{k6},xmm21,xmm30,{sae},3
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+64]
vmovdqu64 zmm5,[rbx+192]
vmovdqu64 zmm21,[rbx+0]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vsubsd xmm12,xmm5,xmm21
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1536]
vmovdqu64 zmm11,[rbx+1728]
vmovdqu64 zmm29,[rbx+1536]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vrsqrt14ss xmm13{k7},xmm11,xmm29
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+832]
vmovdqu64 zmm22,[rbx+1024]
vmovdqu64 zmm11,[rbx+1280]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vgetmantsh xmm3{k7}{z},xmm22,xmm11,223
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubsh xmm11{k2},xmm11,word ptr [rbx+1344]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+832]
vmovdqu64 zmm30,[rbx+320]
vmovdqu64 zmm0,[rbx+64]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vrangesd xmm21,xmm30,qword ptr [rbx+256],224
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+128]
vmovdqu64 zmm4,[rbx+192]
vmovdqu64 zmm22,[rbx+256]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vsubsd xmm0{k2},xmm4,xmm22
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+640]
vmovdqu64 zmm22,[rbx+1472]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vrndscalesh xmm26,xmm26,word ptr [rbx+1344],113
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1728]
vmovdqu64 zmm28,[rbx+1664]
vmovdqu64 zmm19,[rbx+1920]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminss xmm25{k5}{z},xmm28,xmm19,{sae}
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+704]
vmovdqu64 zmm13,[rbx+1408]
vmovdqu64 zmm3,[rbx+1408]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vreducesh xmm5{k5},xmm13,xmm3,{sae},215
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+1472]
vmovdqu64 zmm28,[rbx+1024]
vmovdqu64 zmm3,[rbx+1088]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vminsh xmm22,xmm28,word ptr [rbx+1216]
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+64]
vmovdqu64 zmm28,[rbx+256]
vmovdqu64 zmm31,[rbx+448]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vrsqrt14sd xmm6{k7}{z},xmm28,xmm31
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1920]
vmovdqu64 zmm23,[rbx+1792]
vmovdqu64 zmm12,[rbx+1664]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vrsqrt14ss xmm11{k5},xmm23,xmm12
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+704]
vmovdqu64 zmm9,[rbx+64]
vmovdqu64 zmm10,[rbx+64]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantsd xmm12,xmm9,xmm10,82
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1472]
vmovdqu64 zmm3,[rbx+1280]
vmovdqu64 zmm30,[rbx+1152]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vsubsh xmm10{k2}{z},xmm3,xmm30
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+768]
vmovdqu64 zmm27,[rbx+128]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangesd xmm10,xmm10,xmm27,198
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+1536]
vmovdqu64 zmm12,[rbx+1920]
vmovdqu64 zmm21,[rbx+1536]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ss xmm15,xmm12,xmm21
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+192]
vmovdqu64 zmm19,[rbx+192]
vmovdqu64 zmm9,[rbx+128]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubsd xmm25,xmm19,xmm9
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+1856]
vmovdqu64 zmm13,[rbx+1536]
vmovdqu64 zmm0,[rbx+1536]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vdivss xmm29,xmm13,xmm0
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1600]
vmovdqu64 zmm22,[rbx+1664]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vminss xmm2,xmm22,dword ptr [rbx+1728]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+1664]
vmovdqu64 zmm1,[rbx+1856]
vmovdqu64 zmm28,[rbx+1664]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxss xmm20{k1}{z},xmm1,xmm28
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+448]
vmovdqu64 zmm16,[rbx+192]
vmovdqu64 zmm1,[rbx+384]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vgetexpsd xmm23,xmm16,qword ptr [rbx+64]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+64]
vmovdqu64 zmm7,[rbx+192]
vmovdqu64 zmm22,[rbx+448]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vscalefsd xmm9{k4}{z},xmm7,xmm22
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+448]
vmovdqu64 zmm23,[rbx+384]
vmovdqu64 zmm3,[rbx+128]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vmaxsd xmm21,xmm23,xmm3,{sae}
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1792]
vmovdqu64 zmm22,[rbx+1600]
vmovdqu64 zmm31,[rbx+1664]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vminss xmm7{k2}{z},xmm22,xmm31
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1216]
vmovdqu64 zmm4,[rbx+1472]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vmaxsh xmm6,xmm6,word ptr [rbx+1152]
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+1152]
vmovdqu64 zmm21,[rbx+1408]
vmovdqu64 zmm29,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vrcpsh xmm1,xmm21,word ptr [rbx+1024]
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+896]
vmovdqu64 zmm14,[rbx+192]
vmovdqu64 zmm21,[rbx+320]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangesd xmm17,xmm14,xmm21,{sae},65
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1088]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsh xmm2{k6},xmm2,word ptr [rbx+1472]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+960]
vmovdqu64 zmm27,[rbx+320]
vmovdqu64 zmm4,[rbx+640]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfixupimmsd xmm20{k3},xmm27,xmm4,{sae},19
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+768]
vmovdqu64 zmm14,[rbx+1920]
vmovdqu64 zmm22,[rbx+1600]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreducess xmm26{k7},xmm14,dword ptr [rbx+1600],110
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+192]
vmovdqu64 zmm4,[rbx+64]
vmovdqu64 zmm8,[rbx+128]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vrsqrt14sd xmm10,xmm4,xmm8
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+832]
vmovdqu64 zmm26,[rbx+192]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vreducesd xmm18{k5},xmm26,xmm26,26
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+1664]
vmovdqu64 zmm0,[rbx+1600]
vmovdqu64 zmm16,[rbx+1984]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ss xmm8{k6}{z},xmm0,xmm16
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+512]
vmovdqu64 zmm17,[rbx+1728]
vmovdqu64 zmm20,[rbx+1664]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangess xmm12,xmm17,xmm20,190
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+64]
vmovdqu64 zmm21,[rbx+384]
vmovdqu64 zmm31,[rbx+192]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtsd xmm5{k4}{z},xmm21,qword ptr [rbx+64]
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+1344]
vmovdqu64 zmm3,[rbx+1216]
vmovdqu64 zmm21,[rbx+1088]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vaddsh xmm0,xmm3,xmm21
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+0]
vmovdqu64 zmm26,[rbx+64]
vmovdqu64 zmm2,[rbx+128]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsd xmm19{k2},xmm26,qword ptr [rbx+448]
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+320]
vmovdqu64 zmm31,[rbx+256]
vmovdqu64 zmm14,[rbx+128]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vminsd xmm0{k3}{z},xmm31,xmm14
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+1600]
vmovdqu64 zmm15,[rbx+1792]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vaddss xmm18{k4}{z},xmm18,xmm15,{rn-sae}
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+832]
vmovdqu64 zmm14,[rbx+1344]
vmovdqu64 zmm2,[rbx+1344]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantsh xmm20{k6}{z},xmm14,word ptr [rbx+1280],10
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+512]
vmovdqu64 zmm7,[rbx+1408]
vmovdqu64 zmm19,[rbx+1408]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vreducesh xmm3{k3}{z},xmm7,xmm19,{sae},52
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1664]
vmovdqu64 zmm10,[rbx+1536]
vmovdqu64 zmm4,[rbx+1920]
kmovq k1,[rbx+512]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14ss xmm30,xmm10,xmm4
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+896]
vmovdqu64 zmm27,[rbx+1536]
vmovdqu64 zmm21,[rbx+1728]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantss xmm9{k3},xmm27,dword ptr [rbx+1792],112
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+0]
vmovdqu64 zmm0,[rbx+64]
vmovdqu64 zmm20,[rbx+256]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vsqrtsd xmm4{k7},xmm0,xmm20,{rn-sae}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1024]
vmovdqu64 zmm23,[rbx+1216]
vmovdqu64 zmm28,[rbx+1024]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrtsh xmm2{k2}{z},xmm23,word ptr [rbx+1088]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+1920]
vmovdqu64 zmm15,[rbx+1984]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vrcp14ss xmm31{k6},xmm31,xmm15
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+640]
vmovdqu64 zmm5,[rbx+1536]
vmovdqu64 zmm26,[rbx+1984]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreducess xmm17,xmm5,xmm26,{sae},123
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+704]
vmovdqu64 zmm24,[rbx+1792]
vmovdqu64 zmm27,[rbx+1728]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vreducess xmm15,xmm24,xmm27,153
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1216]
vmovdqu64 zmm24,[rbx+1152]
vmovdqu64 zmm17,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpsh xmm25,xmm24,word ptr [rbx+1216]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+832]
vmovdqu64 zmm3,[rbx+1536]
vmovdqu64 zmm21,[rbx+1664]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrangess xmm10,xmm3,dword ptr [rbx+1664],179
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+64]
vmovdqu64 zmm25,[rbx+0]
vmovdqu64 zmm3,[rbx+0]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcp14sd xmm7,xmm25,xmm3
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+1792]
vmovdqu64 zmm13,[rbx+1536]
vmovdqu64 zmm10,[rbx+1984]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtss xmm3{k4}{z},xmm13,xmm10
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1984]
vmovdqu64 zmm18,[rbx+1664]
vmovdqu64 zmm1,[rbx+1728]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vmulss xmm16{k6}{z},xmm18,dword ptr [rbx+1792]
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+832]
vmovdqu64 zmm17,[rbx+1344]
vmovdqu64 zmm12,[rbx+1472]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscalesh xmm22,xmm17,xmm12,{sae},180
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+1344]
vmovdqu64 zmm3,[rbx+1152]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vgetexpsh xmm31{k6}{z},xmm31,word ptr [rbx+1088]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1472]
vmovdqu64 zmm30,[rbx+1024]
vmovdqu64 zmm18,[rbx+1024]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vaddsh xmm6,xmm30,word ptr [rbx+1216]
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+448]
vmovdqu64 zmm9,[rbx+448]
vmovdqu64 zmm22,[rbx+192]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14sd xmm1{k6}{z},xmm9,xmm22
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+1600]
vmovdqu64 zmm27,[rbx+1664]
vmovdqu64 zmm15,[rbx+1600]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubss xmm21{k7}{z},xmm27,dword ptr [rbx+1728]
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+1728]
vmovdqu64 zmm29,[rbx+1920]
vmovdqu64 zmm28,[rbx+1728]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vmaxss xmm0,xmm29,xmm28
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+1920]
vmovdqu64 zmm9,[rbx+1792]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vaddss xmm5,xmm9,xmm9,{rd-sae}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+1024]
vmovdqu64 zmm0,[rbx+1216]
vmovdqu64 zmm30,[rbx+1216]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrcpsh xmm23{k6}{z},xmm0,xmm30
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+64]
vmovdqu64 zmm13,[rbx+320]
vmovdqu64 zmm12,[rbx+128]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsubsd xmm5{k3},xmm13,xmm12,{rz-sae}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+640]
vmovdqu64 zmm3,[rbx+1664]
vmovdqu64 zmm6,[rbx+1664]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscaless xmm5{k1},xmm3,dword ptr [rbx+1536],251
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+896]
vmovdqu64 zmm22,[rbx+1984]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfixupimmss xmm25{k1},xmm22,dword ptr [rbx+960],172
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+512]
vmovdqu64 zmm27,[rbx+1728]
vmovdqu64 zmm16,[rbx+1728]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vgetmantss xmm18,xmm27,xmm16,{sae},119
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+1280]
vmovdqu64 zmm26,[rbx+1024]
vmovdqu64 zmm24,[rbx+1472]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vmulsh xmm23,xmm26,xmm24
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1664]
vmovdqu64 zmm10,[rbx+1920]
vmovdqu64 zmm7,[rbx+1664]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vmulss xmm14{k7},xmm10,xmm7
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+1280]
vmovdqu64 zmm7,[rbx+1472]
vmovdqu64 zmm10,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vgetexpsh xmm17{k3},xmm7,word ptr [rbx+1472]
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+64]
vmovdqu64 zmm2,[rbx+448]
vmovdqu64 zmm4,[rbx+320]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtsd xmm27,xmm2,xmm4
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+192]
vmovdqu64 zmm16,[rbx+320]
vmovdqu64 zmm17,[rbx+384]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtsd xmm14{k1},xmm16,qword ptr [rbx+320]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+640]
vmovdqu64 zmm23,[rbx+1344]
vmovdqu64 zmm2,[rbx+1024]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrndscalesh xmm19,xmm23,xmm2,140
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+640]
vmovdqu64 zmm19,[rbx+1856]
vmovdqu64 zmm2,[rbx+576]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfixupimmss xmm31,xmm19,dword ptr [rbx+704],103
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+1600]
vmovdqu64 zmm5,[rbx+1600]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetexpss xmm22,xmm22,xmm5
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+576]
vmovdqu64 zmm0,[rbx+1152]
vmovdqu64 zmm9,[rbx+1280]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vgetmantsh xmm4{k5}{z},xmm0,xmm9,{sae},251
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1152]
vmovdqu64 zmm15,[rbx+1280]
vmovdqu64 zmm10,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vdivsh xmm9{k5}{z},xmm15,xmm10
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+128]
vmovdqu64 zmm19,[rbx+320]
vmovdqu64 zmm5,[rbx+128]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminsd xmm10{k7}{z},xmm19,xmm5
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+1728]
vmovdqu64 zmm16,[rbx+1984]
vmovdqu64 zmm11,[rbx+1856]
kmovq k1,[rbx+640]
kmovq k3,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vsqrtss xmm20{k3}{z},xmm16,xmm11,{ru-sae}
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+256]
vmovdqu64 zmm4,[rbx+384]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vmaxsd xmm13{k5},xmm13,xmm4,{sae}
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1600]
vmovdqu64 zmm2,[rbx+1536]
vmovdqu64 zmm29,[rbx+1984]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vgetexpss xmm10{k1},xmm2,xmm29,{sae}
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+1280]
vmovdqu64 zmm30,[rbx+1216]
vmovdqu64 zmm9,[rbx+1408]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrtsh xmm15{k3},xmm30,xmm9
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+640]
vmovdqu64 zmm18,[rbx+1536]
vmovdqu64 zmm2,[rbx+640]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfixupimmss xmm12{k5},xmm18,xmm2,{sae},167
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1728]
vmovdqu64 zmm24,[rbx+1600]
vmovdqu64 zmm18,[rbx+1920]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vrcp14ss xmm13,xmm24,xmm18
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+256]
vmovdqu64 zmm23,[rbx+192]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vminsd xmm21,xmm23,qword ptr [rbx+320]
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm19,[rbx+64]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vsqrtsd xmm9,xmm9,xmm19
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1600]
vmovdqu64 zmm25,[rbx+1664]
vmovdqu64 zmm2,[rbx+1792]
kmovq k1,[rbx+896]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14ss xmm6{k3},xmm25,xmm2
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+256]
vmovdqu64 zmm8,[rbx+256]
vmovdqu64 zmm22,[rbx+64]
kmovq k1,[rbx+640]
kmovq k6,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vsqrtsd xmm10{k6}{z},xmm8,xmm22
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+128]
vmovdqu64 zmm8,[rbx+128]
vmovdqu64 zmm10,[rbx+256]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14sd xmm31,xmm8,qword ptr [rbx+384]
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+320]
vmovdqu64 zmm25,[rbx+256]
vmovdqu64 zmm9,[rbx+64]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vgetexpsd xmm3,xmm25,xmm9
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+320]
vmovdqu64 zmm18,[rbx+0]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vgetexpsd xmm10,xmm18,xmm18
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1280]
vmovdqu64 zmm13,[rbx+1024]
vmovdqu64 zmm24,[rbx+1344]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vdivsh xmm25,xmm13,word ptr [rbx+1472]
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1600]
vmovdqu64 zmm12,[rbx+1856]
vmovdqu64 zmm27,[rbx+1728]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vaddss xmm9{k1},xmm12,xmm27
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+1024]
vmovdqu64 zmm30,[rbx+1152]
vmovdqu64 zmm25,[rbx+1216]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vsubsh xmm1{k1}{z},xmm30,xmm25,{rd-sae}
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1792]
vmovdqu64 zmm9,[rbx+1600]
vmovdqu64 zmm18,[rbx+1728]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vminss xmm25,xmm9,xmm18
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+576]
vmovdqu64 zmm11,[rbx+1408]
vmovdqu64 zmm18,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vrndscalesh xmm10,xmm11,word ptr [rbx+1472],181
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+1600]
vmovdqu64 zmm24,[rbx+1856]
vmovdqu64 zmm25,[rbx+1728]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrt14ss xmm19,xmm24,xmm25
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+832]
vmovdqu64 zmm30,[rbx+64]
vmovdqu64 zmm9,[rbx+256]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vreducesd xmm20{k2},xmm30,xmm9,181
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+320]
vmovdqu64 zmm19,[rbx+320]
vmovdqu64 zmm27,[rbx+384]
kmovq k1,[rbx+640]
kmovq k3,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vsqrtsd xmm31,xmm19,xmm27,{rn-sae}
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm29,[rbx+448]
vmovdqu64 zmm31,[rbx+192]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vsubsd xmm9,xmm29,xmm31,{ru-sae}
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+1536]
vmovdqu64 zmm13,[rbx+1728]
vmovdqu64 zmm27,[rbx+1728]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmulss xmm29,xmm13,xmm27
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+64]
vmovdqu64 zmm6,[rbx+320]
vmovdqu64 zmm11,[rbx+192]
kmovq k1,[rbx+512]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vminsd xmm3{k7},xmm6,xmm11
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+1024]
vmovdqu64 zmm18,[rbx+1088]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vscalefsh xmm3{k1}{z},xmm3,xmm18
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+64]
vmovdqu64 zmm23,[rbx+448]
vmovdqu64 zmm26,[rbx+256]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vmulsd xmm1{k6},xmm23,xmm26
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+320]
vmovdqu64 zmm21,[rbx+256]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsd xmm4{k1},xmm21,xmm21
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1408]
vmovdqu64 zmm0,[rbx+1216]
vmovdqu64 zmm9,[rbx+1024]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vminsh xmm2{k4},xmm0,xmm9
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+1408]
vmovdqu64 zmm17,[rbx+1216]
vmovdqu64 zmm9,[rbx+1472]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vdivsh xmm12{k4},xmm17,xmm9
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+384]
vmovdqu64 zmm7,[rbx+320]
vmovdqu64 zmm16,[rbx+0]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vmaxsd xmm11,xmm7,xmm16,{sae}
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1280]
vmovdqu64 zmm25,[rbx+1216]
vmovdqu64 zmm20,[rbx+1472]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vrsqrtsh xmm16{k1}{z},xmm25,xmm20
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+1728]
vmovdqu64 zmm11,[rbx+1600]
vmovdqu64 zmm19,[rbx+1536]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vaddss xmm26,xmm11,xmm19,{ru-sae}
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1856]
vmovdqu64 zmm28,[rbx+1728]
vmovdqu64 zmm16,[rbx+1856]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vmulss xmm2,xmm28,xmm16
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1280]
vmovdqu64 zmm21,[rbx+1408]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vrcpsh xmm16{k2},xmm21,xmm21
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+832]
vmovdqu64 zmm8,[rbx+1728]
vmovdqu64 zmm23,[rbx+640]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfixupimmss xmm20{k6},xmm8,xmm23,214
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+0]
vmovdqu64 zmm9,[rbx+256]
vmovdqu64 zmm25,[rbx+0]
kmovq k1,[rbx+640]
kmovq k5,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vminsd xmm2,xmm9,xmm25
vmovdqu64 [rdi],zmm2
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
.quad 0xbfee4b20514e4a33,0xc04bd63812c06adb,0xbfdd2b27df1906b1,0xc01ea3d42a148403,0xc13d000000000000,0x3fc8d0468d38ee43,0x48b8000000000000,0xbfd0800000000000
.quad 0x3fe0000000000000,0xbff0000000000000,0x8010000000000000,0x8000000000000000,0xc045c290a4d1ede3,0xc0234939b7ebf0ef,0xbfb181d638f806f6,0xbfb8488a752e5a04
.quad 0x40cc45e0faeb816f,0xbfb60e1c7f402389,0x43e0000000000000,0x3fe0000000000000,0xc1e0000000000000,0x3ffe000000000000,0xc0582a5f9b1aa8ea,0x3fb5800000000000
.quad 0x3fca0ae802adc485,0x8010000000000000,0xbfd32cb4fc8a5f28,0xc00858116a7fee54,0xbfce0b05c11e96e4,0xde94000000000000,0xbf9f800000000000,0x0
.quad 0x403e62c17e67fbfe,0x4030c00000000000,0xc0eaa184ff7196cd,0x41e0000000000000,0xc04f175def4058b4,0x400d45dd09fb0a12,0xbfc7700000000000,0x3fdd32a4416b3e1d
.quad 0x1eedfdf4b75c5446,0x403f800000000000,0x41e0000000000000,0xfffffffffffff,0x3f60a133d79a885f,0xc0c356471dc44aa8,0x3fe0000000000000,0x3feecb4d0ea87ba0
.quad 0x41f0000000000000,0xffefffffffffffff,0x4165760ad0bccab3,0xdca4000000000000,0xbfd17a12a72182a3,0x3fe8b31ae10d241c,0x3ff8000000000000,0xc1e0000000000000
.quad 0x8000000000000001,0x4039c4f040581cc9,0x36a0000000000000,0xbffc000000000000,0xfffffffffffff,0xbfd4000000000000,0xbfd10e123f133d06,0xbfbd9ab2a067c734
.quad 0xb9c50cb9f2d7058c,0x5d442d261e0dc984,0x4fde67efa7d2b4ad,0xd300976c51fb8b58,0x9dc726ac051901cf,0xffffffffffffffff,0xbc1e26af95bf6c4d,0xffffffffffffffff
.quad 0xc08fb9adde747280,0xd7d1d700802cfc20,0x8097f08180fdffff,0x6b96b0080afe2a5,0x8080ff1e4d8622ff,0xfce60f76801f97e8,0xa7560086e74a8010,0x850080d11af171a7
.quad 0xddf299a86e87453a,0xed9e8dbf1a2da41a,0x930418fd5edc19a7,0x2d900c753cef0000,0x52718000ea58ab23,0xa41298ca6e45ffff,0x51171f83387a55ee,0xc48affff72ffffff
.quad 0x8083caafc37d2955,0x8000000000000000,0x610f36f376dee609,0x2f7df6f93139c449,0x817ac40f51414cb8,0xa681b9de2810ce73,0xebe5a62080f6d8da,0x7d2b66407de7edf0
.quad 0x80000000e3964eaa,0xffff22952ac27f0b,0xfec989fd9e42d431,0x8f4226850000,0xffffb2358000b2bd,0x3e82d6fd1e82c81a,0xb6418e966e3ba28f,0x7c30ab1087d4e2bf
.quad 0x23ab53b049b25c85,0x45a48e27afdd5451,0x833d3875d7f639c2,0x5216351bfbe9da6b,0x88a319461d061843,0xffffffffffffffff,0x4bc5d68249b34dbb,0xe27f858062f5b05b
.quad 0x8e161ee1adcbbadd,0x4fcb97fa000040cc,0x5840e5742322345b,0xffff000008905026,0xd9116a64782d68d2,0xb81781a85c4c1c12,0xb5531f14734a7f92,0xf623eb1a96f8223f
.quad 0x30d747ffa33623ff,0x3d2cc58000e680,0x92dc623d10cd80,0x3773860200c76109,0x80ff00f2f318ff60,0x69db90f9d3794afd,0x8eb900e6275f8eb8,0xe019dcff2e4953ff
.quad 0xac8054a6ffa8fa00,0x4500167c41003498,0xfe84c3c031695680,0xbdc835e650904820,0x4528c0a045004fe0,0x6280410034114373,0x5b912a00b05c5140,0xbc007e003cc94803
.quad 0xb9a083fffc004379,0xd2c07e3c7cdd4480,0x5000da3944bed330,0x2e0d800183ffc1da,0xc79f840038783e00,0x9337911a7e00cb58,0x3927c6703100acc0,0x56c396120000aa22
.quad 0x7e00caa0562dd500,0x3e004700cbfe8001,0x340055a746180001,0x525848e84500c5c4,0x7d007d004000c8fd,0xe2df7d007817c7a0,0xd2e0fc00aff3c96c,0xd2477d005f1d3a00
.quad 0x1775800066008000,0x4c893800c9e02d43,0x2b004f7eb4803800,0x3500545eb6005080,0x3b97b15cc7401350,0xc600abe04000f900,0xfed4cde8d7ae0000,0xbdaa44d4d4b754f3
.quad 0xc9154ea436205595,0xfeadca21b3efd357,0x468503ffb0004300,0x7c003a5b568eb500,0x9d008c00f263cc0e,0x4ce003ffbb003f76,0xd782486ca269f5ad,0x47e832f1bc009a95
.quad 0x3aca3650d21fb5a8,0x8000b93f5d00cb5f,0x3d4a3c0039c00001,0x1200af997e00b913,0xb39d7c003c00f16f,0x4500c728bec03081,0x375883ff7c005600,0x3c30346403ffe618
.quad 0x3ff0001279e4200,0x2e003b2c3b260400,0x4388985a4100cde6,0xb1508f0c41bba640,0xb72ed93904007d00,0xbf3b000103ff2c23,0xace0362d4100bd15,0x3780ce00c1c0e537
.quad 0xee7f485a2e803e76,0xe18838e68000bc00,0xbbf0fbffa3cccc06,0x80018400b19e3c00,0x5a483bfe7c006710,0x7bff4a0cbc0039c0,0x62007c85c6566bc0,0x40003ff0001bc00
.quad 0xc214000020d60000,0x42b68d82c0600000,0x402000000c53df94,0xbe1400007f800000,0x4bf18000ffc12345,0x41c000000fd80000,0x4249291400000000,0x3de000005f000000
.quad 0x3f600000c06b11d7,0xffc12345bf160000,0xc29c0000b56cdb4f,0xcf0000007f7fffff,0xc17c00004209ac7c,0x40200000bebc0000,0x3f80000080000000,0x401f8a1e42600000
.quad 0x417e43db3a8b8000,0x5f0000007f800000,0xffa000013e508d24,0xea045d6e3dac0000,0x3e14e07e807fffff,0x3e69d78343200000,0x41600000d20c171d,0xc149ee28477fe000
.quad 0xdf000000c0ec0000,0x3da5eb673f000000,0xaf05927140b5fd2e,0x44a30000df000000,0xa444f21441d00000,0x401a986dfc6d7fcf,0x40b3a06441820000,0x1e8a0adb40800000
.quad 0xbf800000c24f091b,0xff8000007f800000,0x3ff4000042f04190,0x402000001de4354f,0xbaa40000448bbc10,0x387fc000433bec2d,0xd874b2d9c0991f04,0x42f0050540400000
.quad 0x3e6ccc533eb00000,0x41ef976fbddb90b1,0x3a6000004069ce68,0x6adc2c57acff47d5,0x41e99b92bda00000,0xdf0000007f812345,0x62088000c1980000,0x412235ed21060a33
.quad 0x7b80000beae2a49,0x485800003ebbea92,0x387fc0003f800000,0x807fffff40200000,0xc0000000c0e00000,0x3dabe09640c4f87f,0x40cc0bfb42b40000,0x39a35db64f800000
.quad 0xca000000007fffff,0xc2c20000cf000000,0xbe7000003df10fa3,0xff800000415e0000,0x3f0000003fee92b3,0x800000013ec00000,0x3e6400005f000000,0x41db2dbf82f4f01f
.bss
.balign 64
out: .zero 15360
hex: .zero 30720
