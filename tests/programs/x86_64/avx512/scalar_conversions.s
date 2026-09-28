.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm23,[rbx+128]
vmovdqu64 zmm24,[rbx+448]
vmovdqu64 zmm22,[rbx+64]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtss2sd xmm23{k7}{z},xmm24,dword ptr [rbx+192]
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+768]
vmovdqu64 zmm16,[rbx+1280]
vmovdqu64 zmm6,[rbx+1472]
kmovq k1,[rbx+704]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsd2si rcx,xmm6
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1152]
vmovdqu64 zmm21,[rbx+1152]
vmovdqu64 zmm8,[rbx+1152]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2ss xmm25{k1},xmm21,xmm8
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+896]
vmovdqu64 zmm6,[rbx+1856]
vmovdqu64 zmm5,[rbx+1792]
kmovq k1,[rbx+768]
kmovq k2,k1
mov rcx,[rbx+1600]
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtusi2sd xmm18,xmm6,ecx
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+832]
vmovdqu64 zmm4,[rbx+1024]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtsd2usi rcx,xmm4,{rd-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+704]
vmovdqu64 zmm23,[rbx+1920]
vmovdqu64 zmm16,[rbx+1792]
kmovq k1,[rbx+768]
mov rcx,[rbx+1792]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2sh xmm18,xmm23,qword ptr [rbx+1984]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+960]
vmovdqu64 zmm20,[rbx+2304]
vmovdqu64 zmm5,[rbx+2176]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vcvtsh2si ecx,word ptr [rbx+2176]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+832]
vmovdqu64 zmm15,[rbx+2112]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvttsh2usi ecx,xmm15
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+2432]
vmovdqu64 zmm15,[rbx+2432]
vmovdqu64 zmm21,[rbx+2496]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtsh2ss xmm18,xmm15,xmm21
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+768]
vmovdqu64 zmm11,[rbx+256]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtss2usi ecx,xmm11
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1280]
vmovdqu64 zmm26,[rbx+1408]
vmovdqu64 zmm31,[rbx+1216]
kmovq k1,[rbx+576]
kmovq k4,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtsd2ss xmm30,xmm26,xmm31,{ru-sae}
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+832]
vmovdqu64 zmm30,[rbx+2240]
vmovdqu64 zmm1,[rbx+2368]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2usi rcx,xmm1
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+640]
vmovdqu64 zmm26,[rbx+1536]
vmovdqu64 zmm5,[rbx+1856]
kmovq k1,[rbx+960]
kmovq k5,k1
mov rcx,[rbx+1600]
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtusi2ss xmm18,xmm26,rcx,{rd-sae}
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+960]
vmovdqu64 zmm15,[rbx+128]
vmovdqu64 zmm19,[rbx+320]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2usi ecx,xmm19
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+512]
vmovdqu64 zmm18,[rbx+64]
vmovdqu64 zmm13,[rbx+192]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtss2si rcx,xmm13
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+512]
vmovdqu64 zmm20,[rbx+2112]
vmovdqu64 zmm18,[rbx+2496]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2si rcx,xmm18
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+512]
vmovdqu64 zmm27,[rbx+1856]
kmovq k1,[rbx+576]
mov rcx,[rbx+1856]
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvtsi2sd xmm14,xmm14,qword ptr [rbx+1856]
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+704]
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm8,[rbx+384]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2si ecx,xmm8,{ru-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+576]
vmovdqu64 zmm16,[rbx+2368]
vmovdqu64 zmm22,[rbx+2496]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtsh2usi rcx,xmm22
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+576]
vmovdqu64 zmm18,[rbx+1216]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2si ecx,xmm18,{rz-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+960]
vmovdqu64 zmm2,[rbx+1920]
vmovdqu64 zmm26,[rbx+1792]
kmovq k1,[rbx+832]
mov rcx,[rbx+1600]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtusi2ss xmm4,xmm2,ecx
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+704]
vmovdqu64 zmm15,[rbx+1728]
vmovdqu64 zmm12,[rbx+1792]
kmovq k1,[rbx+768]
kmovq k4,k1
mov rcx,[rbx+1984]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2sd xmm11,xmm15,rcx
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+768]
vmovdqu64 zmm17,[rbx+0]
vmovdqu64 zmm15,[rbx+256]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2usi rcx,xmm15
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+704]
vmovdqu64 zmm13,[rbx+1664]
vmovdqu64 zmm1,[rbx+1600]
kmovq k1,[rbx+704]
kmovq k2,k1
mov rcx,[rbx+1536]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2ss xmm7,xmm13,ecx,{ru-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+576]
vmovdqu64 zmm30,[rbx+1664]
vmovdqu64 zmm16,[rbx+1792]
kmovq k1,[rbx+640]
kmovq k6,k1
mov rcx,[rbx+1856]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2sh xmm19,xmm30,rcx,{rz-sae}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+1280]
vmovdqu64 zmm15,[rbx+1216]
vmovdqu64 zmm18,[rbx+1216]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2ss xmm8,xmm15,xmm18
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+896]
vmovdqu64 zmm19,[rbx+2368]
vmovdqu64 zmm31,[rbx+2304]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2si ecx,word ptr [rbx+2112]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+512]
vmovdqu64 zmm14,[rbx+1024]
vmovdqu64 zmm19,[rbx+1216]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2si rcx,xmm19,{rd-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+896]
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm22,[rbx+128]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvttss2usi ecx,dword ptr [rbx+384]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+640]
vmovdqu64 zmm7,[rbx+256]
vmovdqu64 zmm13,[rbx+256]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2si ecx,dword ptr [rbx+0]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+832]
vmovdqu64 zmm15,[rbx+320]
vmovdqu64 zmm24,[rbx+0]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttss2usi ecx,xmm24,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+704]
vmovdqu64 zmm24,[rbx+1408]
vmovdqu64 zmm21,[rbx+1216]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtsd2usi ecx,qword ptr [rbx+1024]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+640]
vmovdqu64 zmm15,[rbx+2112]
vmovdqu64 zmm17,[rbx+2048]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtsh2si ecx,xmm17,{ru-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+768]
vmovdqu64 zmm19,[rbx+64]
vmovdqu64 zmm15,[rbx+448]
kmovq k1,[rbx+896]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2si ecx,dword ptr [rbx+448]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+832]
vmovdqu64 zmm17,[rbx+2176]
vmovdqu64 zmm9,[rbx+2048]
kmovq k1,[rbx+768]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2usi ecx,xmm9
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+832]
vmovdqu64 zmm24,[rbx+1984]
vmovdqu64 zmm6,[rbx+1664]
kmovq k1,[rbx+576]
kmovq k2,k1
mov rcx,[rbx+1856]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2sh xmm22,xmm24,ecx
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+704]
vmovdqu64 zmm9,[rbx+1856]
vmovdqu64 zmm31,[rbx+1664]
kmovq k1,[rbx+704]
kmovq k4,k1
mov rcx,[rbx+1984]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtsi2sd xmm12,xmm9,dword ptr [rbx+1728]
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+704]
vmovdqu64 zmm3,[rbx+1792]
kmovq k1,[rbx+832]
mov rcx,[rbx+1984]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2ss xmm4,xmm4,ecx
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+192]
vmovdqu64 zmm4,[rbx+256]
vmovdqu64 zmm24,[rbx+384]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2sd xmm23{k2},xmm4,xmm24
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+960]
vmovdqu64 zmm15,[rbx+2048]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvtsh2si ecx,xmm15,{rz-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+512]
vmovdqu64 zmm21,[rbx+1216]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsd2si ecx,xmm21
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+640]
vmovdqu64 zmm3,[rbx+1344]
vmovdqu64 zmm18,[rbx+1280]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtsd2usi ecx,xmm18,{rn-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+640]
vmovdqu64 zmm6,[rbx+1600]
vmovdqu64 zmm1,[rbx+1856]
kmovq k1,[rbx+832]
kmovq k7,k1
mov rcx,[rbx+1792]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2sd xmm27,xmm6,rcx,{rd-sae}
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1280]
vmovdqu64 zmm3,[rbx+1344]
vmovdqu64 zmm24,[rbx+1024]
kmovq k1,[rbx+704]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2ss xmm25{k6},xmm3,xmm24
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+2240]
vmovdqu64 zmm5,[rbx+2112]
vmovdqu64 zmm9,[rbx+2112]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vcvtsh2ss xmm27{k3}{z},xmm5,word ptr [rbx+2304]
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+640]
vmovdqu64 zmm20,[rbx+2048]
vmovdqu64 zmm17,[rbx+2432]
kmovq k1,[rbx+896]
kmovq k6,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcvttsh2si ecx,xmm17
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1280]
vmovdqu64 zmm17,[rbx+1408]
vmovdqu64 zmm7,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2ss xmm28,xmm17,xmm7
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+704]
vmovdqu64 zmm27,[rbx+2368]
vmovdqu64 zmm13,[rbx+2176]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsh2si rcx,word ptr [rbx+2240]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+768]
vmovdqu64 zmm11,[rbx+1088]
vmovdqu64 zmm7,[rbx+1024]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2si ecx,xmm7
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+512]
vmovdqu64 zmm15,[rbx+2240]
vmovdqu64 zmm24,[rbx+2368]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2si ecx,word ptr [rbx+2048]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+768]
vmovdqu64 zmm20,[rbx+1856]
vmovdqu64 zmm2,[rbx+1920]
kmovq k1,[rbx+704]
kmovq k7,k1
mov rcx,[rbx+1984]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2sh xmm31,xmm20,ecx
vmovdqu64 [rdi],zmm31
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+896]
vmovdqu64 zmm29,[rbx+1856]
vmovdqu64 zmm14,[rbx+1536]
kmovq k1,[rbx+704]
mov rcx,[rbx+1664]
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtsi2sh xmm19,xmm29,rcx,{ru-sae}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+2048]
vmovdqu64 zmm13,[rbx+2496]
vmovdqu64 zmm11,[rbx+2368]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtsh2ss xmm6,xmm13,xmm11
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+512]
vmovdqu64 zmm26,[rbx+2240]
vmovdqu64 zmm7,[rbx+2240]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvttsh2usi rcx,word ptr [rbx+2176]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+2496]
vmovdqu64 zmm5,[rbx+2048]
vmovdqu64 zmm13,[rbx+2304]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvtsh2sd xmm26,xmm5,word ptr [rbx+2368]
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+576]
kmovq k1,[rbx+832]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2si ecx,xmm21
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+384]
vmovdqu64 zmm14,[rbx+128]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvtss2sd xmm1{k2},xmm1,xmm14,{sae}
vmovdqu64 [rdi],zmm1
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+64]
vmovdqu64 zmm27,[rbx+64]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtss2sh xmm3,xmm3,xmm27,{ru-sae}
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+704]
vmovdqu64 zmm29,[rbx+2496]
vmovdqu64 zmm1,[rbx+2368]
kmovq k1,[rbx+832]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsh2si ecx,xmm1,{ru-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+960]
vmovdqu64 zmm19,[rbx+1408]
vmovdqu64 zmm5,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsd2si rcx,xmm5,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+640]
vmovdqu64 zmm25,[rbx+1856]
vmovdqu64 zmm1,[rbx+1664]
kmovq k1,[rbx+640]
kmovq k2,k1
mov rcx,[rbx+1920]
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtusi2ss xmm13,xmm25,dword ptr [rbx+1600]
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+576]
vmovdqu64 zmm29,[rbx+128]
vmovdqu64 zmm0,[rbx+256]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttss2usi rcx,xmm0
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+512]
vmovdqu64 zmm26,[rbx+2176]
vmovdqu64 zmm19,[rbx+2112]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvttsh2usi rcx,xmm19
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+640]
vmovdqu64 zmm28,[rbx+1536]
vmovdqu64 zmm31,[rbx+1536]
kmovq k1,[rbx+640]
mov rcx,[rbx+1536]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtsi2sh xmm23,xmm28,ecx,{rz-sae}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+2240]
vmovdqu64 zmm15,[rbx+2304]
vmovdqu64 zmm0,[rbx+2112]
kmovq k1,[rbx+896]
kmovq k7,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtsh2ss xmm11{k7},xmm15,xmm0
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+512]
vmovdqu64 zmm18,[rbx+1536]
vmovdqu64 zmm22,[rbx+1984]
kmovq k1,[rbx+960]
kmovq k3,k1
mov rcx,[rbx+1856]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2sh xmm0,xmm18,ecx
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+512]
vmovdqu64 zmm20,[rbx+128]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtss2si ecx,xmm20
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1152]
vmovdqu64 zmm4,[rbx+1472]
vmovdqu64 zmm26,[rbx+1216]
kmovq k1,[rbx+768]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2sh xmm28{k1},xmm4,qword ptr [rbx+1344]
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+960]
vmovdqu64 zmm28,[rbx+128]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2usi ecx,dword ptr [rbx+448]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+512]
vmovdqu64 zmm22,[rbx+0]
vmovdqu64 zmm6,[rbx+0]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvttss2si rcx,xmm6,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+64]
vmovdqu64 zmm16,[rbx+64]
vmovdqu64 zmm26,[rbx+128]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2sd xmm15{k5},xmm16,xmm26,{sae}
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+832]
vmovdqu64 zmm0,[rbx+2176]
vmovdqu64 zmm15,[rbx+2304]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcvttsh2usi rcx,word ptr [rbx+2048]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+832]
vmovdqu64 zmm31,[rbx+1152]
vmovdqu64 zmm7,[rbx+1280]
kmovq k1,[rbx+960]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2usi ecx,xmm7
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+960]
vmovdqu64 zmm9,[rbx+1344]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vcvttsd2usi ecx,xmm9
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+960]
vmovdqu64 zmm4,[rbx+2112]
vmovdqu64 zmm25,[rbx+2176]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2si rcx,xmm25
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+896]
vmovdqu64 zmm18,[rbx+320]
vmovdqu64 zmm7,[rbx+64]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttss2si ecx,xmm7
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+960]
vmovdqu64 zmm20,[rbx+1600]
vmovdqu64 zmm3,[rbx+1664]
kmovq k1,[rbx+896]
mov rcx,[rbx+1536]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2sd xmm22,xmm20,ecx
vmovdqu64 [rdi],zmm22
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+576]
vmovdqu64 zmm20,[rbx+2112]
vmovdqu64 zmm2,[rbx+2304]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcvtsh2si rcx,xmm2
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+576]
vmovdqu64 zmm30,[rbx+1856]
vmovdqu64 zmm1,[rbx+1792]
kmovq k1,[rbx+832]
kmovq k5,k1
mov rcx,[rbx+1728]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtusi2sd xmm3,xmm30,qword ptr [rbx+1920]
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+2112]
vmovdqu64 zmm21,[rbx+2048]
vmovdqu64 zmm27,[rbx+2368]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtsh2ss xmm14,xmm21,xmm27
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+2304]
vmovdqu64 zmm31,[rbx+2496]
vmovdqu64 zmm13,[rbx+2368]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsh2ss xmm30{k5},xmm31,xmm13
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+576]
vmovdqu64 zmm16,[rbx+2240]
vmovdqu64 zmm25,[rbx+2176]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vcvttsh2si rcx,xmm25,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+896]
vmovdqu64 zmm24,[rbx+1792]
kmovq k1,[rbx+512]
kmovq k7,k1
mov rcx,[rbx+1664]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtusi2sh xmm19,xmm19,ecx
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+640]
vmovdqu64 zmm14,[rbx+256]
vmovdqu64 zmm8,[rbx+448]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtss2si ecx,xmm8,{ru-sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+576]
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm18,[rbx+384]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttss2usi rcx,xmm18,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+448]
vmovdqu64 zmm22,[rbx+448]
vmovdqu64 zmm21,[rbx+192]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcvtss2sd xmm9,xmm22,xmm21
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1408]
vmovdqu64 zmm22,[rbx+1088]
vmovdqu64 zmm0,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2ss xmm13,xmm22,xmm0,{rn-sae}
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+960]
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm12,[rbx+64]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcvtss2usi rcx,dword ptr [rbx+384]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+576]
vmovdqu64 zmm25,[rbx+1024]
vmovdqu64 zmm11,[rbx+1152]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsd2usi rcx,xmm11,{sae}
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+1472]
vmovdqu64 zmm7,[rbx+1024]
vmovdqu64 zmm25,[rbx+1088]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsd2sh xmm24{k5},xmm7,qword ptr [rbx+1088]
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+640]
vmovdqu64 zmm2,[rbx+2304]
vmovdqu64 zmm4,[rbx+2176]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsh2usi rcx,xmm4
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+640]
vmovdqu64 zmm21,[rbx+2176]
vmovdqu64 zmm17,[rbx+2304]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2usi rcx,word ptr [rbx+2176]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+960]
vmovdqu64 zmm7,[rbx+1536]
vmovdqu64 zmm1,[rbx+1536]
kmovq k1,[rbx+960]
kmovq k3,k1
mov rcx,[rbx+1728]
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vcvtusi2sd xmm3,xmm7,ecx
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+576]
vmovdqu64 zmm4,[rbx+2304]
vmovdqu64 zmm26,[rbx+2240]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvttsh2usi rcx,word ptr [rbx+2368]
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+768]
vmovdqu64 zmm5,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtsd2usi rcx,xmm5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+2368]
vmovdqu64 zmm4,[rbx+2304]
vmovdqu64 zmm17,[rbx+2176]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcvtsh2sd xmm2,xmm4,word ptr [rbx+2240]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+704]
vmovdqu64 zmm19,[rbx+1728]
vmovdqu64 zmm27,[rbx+1536]
kmovq k1,[rbx+704]
kmovq k5,k1
mov rcx,[rbx+1792]
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcvtusi2ss xmm20,xmm19,qword ptr [rbx+1728]
vmovdqu64 [rdi],zmm20
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+960]
vmovdqu64 zmm25,[rbx+256]
vmovdqu64 zmm28,[rbx+192]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcvtss2si ecx,xmm28
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+768]
vmovdqu64 zmm12,[rbx+1536]
kmovq k1,[rbx+704]
kmovq k6,k1
mov rcx,[rbx+1920]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcvtsi2ss xmm11,xmm12,ecx
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+512]
vmovdqu64 zmm17,[rbx+1856]
vmovdqu64 zmm6,[rbx+1920]
kmovq k1,[rbx+896]
kmovq k5,k1
mov rcx,[rbx+1856]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcvtsi2sh xmm25,xmm17,ecx
vmovdqu64 [rdi],zmm25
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
.quad 0xc11a00003e339472,0xffc123457f800000,0x42400000403e8000,0xc05fbacb1b266223,0xc252023140080000,0xc5000000df000000,0x7fc0000080800000,0x32e18000407ae003
.quad 0xe37a642b80000001,0x3a0800003f052d0d,0xffc12345c16d1f22,0x3dc0ea2e4f800000,0xbed000003f823e5a,0xd300000041880000,0x411a3eff401bd86f,0x3fad1310387fc000
.quad 0x3e99bb0c40e62c2b,0x3e10a6f73d986831,0xc038d0ebbf30bd76,0x67b291e7bdfc5500,0x42e78000e686a449,0xcd9a30a833000000,0x7f80000041200000,0x7fc0000040800000
.quad 0xbff3fda949745ea0,0xc685e517ff7fffff,0x14a10d023dd47367,0xbe4000003e319a57,0x33000000ff7fffff,0x40e46865f3400000,0x3f60000041860000,0x427f1e867f1762ea
.quad 0x80000001bf340000,0xc2825b92c13c5d64,0x7fffff42b40000,0x40afa1577f812345,0x421000003a000000,0xbe2299f6c2aeb386,0xdd00000bec00000,0x42000000c1d00000
.quad 0xbfbafa4441060000,0x411996e4c180a957,0x3feb2ded41128abd,0x41c8ddedbf398000,0x476800003e900000,0x7cb1b6babd900000,0xc2400000c2517e33,0xcf56000080000000
.quad 0x3e6ce66380000000,0xc0fce41e90860000,0x41f30000bec80000,0x3d1c00004156b2e3,0x3fc000003f0d35e9,0x24c0000033000000,0x3e21ad07b151e6ee,0x41006f4b42e00000
.quad 0xbe49be303fc00000,0xdf00000041980000,0x3b68dd704eb19f62,0x143540000,0xc28a3ae533000000,0x477fe000bece0000,0x42f9ff6dbda30000,0xbed2cbb480000000
.quad 0x4320544610e5b580,0xbf8821a3e321bc11,0x8148bf438c6bac3b,0x61c5cd742192e051,0xb6f1a0d4edde2dde,0xe34def0d2db0f2fd,0x0,0xff45cfb957c115d1
.quad 0xb8fbba94145a184c,0x8d335c59,0xffffffff0955cf7b,0xed5869d7ca5b333,0x1bbfce61c13e2ddd,0x8102f0e5025f65e9,0xa23d9a3480000000,0xeb7ebeb04a5eb2b
.quad 0xbebbe690ed523431,0x729d76931407c2b8,0xe1b9158cf65b7fc5,0x8ddf3968ffffffff,0x522e974bf2fae492,0xa95f6d62fec86564,0x94431cfa128f53a,0xd778f66a56d8c6f8
.quad 0x45673259ff92790e,0x37e1cb162418ba10,0xc7e9ff00ff1c2f79,0xff91a65aff321352,0x803c0f21bdcde01c,0xde9d16d6d5ab1104,0x4580c38080e4ffc9,0xa50ea3fc22ff7b84
.quad 0x760b8000552b6bd4,0x1c7700000e0369be,0x284d73d4006a9a09,0x53b9ffffe43df602,0x4cf580002702ffff,0xffff1ccae883f217,0xe799cb206b42afcf,0xcc680000ed1ffff
.quad 0xc0a211bab9c84640,0x43f9fd9c7e2dc213,0xf12017552033b64b,0xc17c18fc00000000,0xffffffff874434a0,0xc4e5b5d11b11887d,0xd4764d4ae971ae51,0x97fcb6f980000000
.quad 0xff3d8b34d8ebce80,0xc050103300fdefaf,0xa98f092b1c59d3b9,0x8c8be08103032fb9,0xffd7b20bb4809e5a,0xd7007406763805d0,0x4aacb01fabba2fb,0xd3800800801500db
.quad 0x80000000e55d716f,0xef19e47208c14dae,0x80000000ce1ce824,0x8806bc2057ff509d,0xd92c1eda,0x9bb0140,0xabd269ccffffffff,0x105f0ce5f5b86dad
.quad 0xfffffffffffff,0x3feb000000000000,0xbfdbd4a38a3dfd2c,0x3fb0000000000000,0xc038000000000000,0x93abd482ca39b8bc,0x400768139d586dda,0xbfd2e7c47294e71a
.quad 0x17b63af248b894ab,0x3ff8000000000000,0xbfed2f88cad977ad,0xc024dfacb29e9488,0xbfc9579c3ca5774c,0x3fc8324bdf2bed1f,0xc00c000000000000,0x7ff8000000000000
.quad 0xfe11467e7c5a57e4,0xbff0000000000000,0xc0559fe4892b4994,0x3fc1800000000000,0xc058700000000000,0xbfc222d265f30e24,0xc009e1e4b899814c,0xc00bfb22042e0958
.quad 0x10000000000000,0x8010000000000000,0xc036000000000000,0xb6b0b271fded2f82,0x3fb0000000000000,0xbf9a487936cbc824,0xbfbe800000000000,0xbff0000000000000
.quad 0xbfd4000000000000,0x3fd584c3dbef26ac,0x3fc6000000000000,0x3feb800000000000,0xc03ab7f8b04df120,0xbf4f800000000000,0xc01b3189cfbcb563,0x9cdc000000000000
.quad 0x10000000000000,0x3fbaeaa2cc882eec,0xc1e0000000000000,0xbffc060bc1e3b888,0xbf68aa9af73a79ee,0xc018ffe0d284cad7,0x7ba6100000000000,0xfff8000000012345
.quad 0x3fded83cec35e5fa,0xbfc9025bad42d429,0xfffffffffffff,0x305348f55936c4e3,0xc046b6edf11f4e0d,0x8010000000000000,0xc019e448d67c5173,0x3ffd8855c5a12f03
.quad 0x3ff8000000000000,0x4032b2d11de1575c,0x8010000000000000,0xc0032d8fff7024f1,0x36a0000000000000,0x410d75d144e2ecea,0xc049000000000000,0x3fd32e66bf5148fe
.quad 0x3de5,0x2d0c1f01413e75f1,0x704521e2,0x1000001,0x1000001,0xaf601aa330,0x6d46bdd35917e0,0x8685bc8e95c6f1bf
.quad 0x1000001,0xfff3d0a4778f7b1a,0x685e55b76,0xa3e4c4716f24db2e,0xfffff893a832f0b6,0xdec1ae9b12a,0x19a32797,0xffffff41f1d9df72
.quad 0xae2ee4e9b0160177,0xffffffffffffffbc,0x697669ef0fec4f56,0xfffffffffff17e9d,0xf3075ec117aaa6cd,0xc88a4cbb126c8def,0x0,0x3bcf07df0c13b4cf
.quad 0x20ce7ccd1,0x17e,0x16,0x33afcabdbc4,0xe6cc2d61e092fd69,0x4ac600ec14b874bf,0x78b1456ee0ed352f,0xb3
.quad 0x76793c3228c0178c,0xf617724dae29,0x74222b,0x98,0xfffffffffe7a6718,0x92306c8acddfee8e,0x5511dd499c284ab3,0xfffff43bb58023ec
.quad 0x349d5957df06,0x60a4ff33,0x4659bf,0x8000000000000000,0xefe89df082bed928,0x547eda5920f24e8f,0xfffffffffffffe7d,0xd30a62
.quad 0xfffffffd7e55cbb2,0xffffffbaa25079c7,0xf1f862c1b6fbb6b,0x13c27b6be37c1ba1,0xfffffffffffffffd,0xda97f6d75eff4676,0xc3378f7059fd6ff2,0x8c6285cf04459b45
.quad 0x662e487d0eb4b77a,0xfffffffffffffbff,0xa17e525d8726,0x74c35b505bb1f9d0,0xfffffffffffffae1,0xffe0,0x390b263180f3,0x7f4ce4
.quad 0xbc0003ff3e00b3dc,0x410b188041003688,0xc00049ab47843b60,0x84007c5ab200fe01,0xb1004000ba0eb900,0xbc00019d5a6db907,0xd1f38001af003c00,0xc90030f039d64500
.quad 0x50facb4603ffb040,0x84004778d3f08001,0xd100b0ded1004582,0xbc009271ac461132,0x86e17c005b2e8000,0xacb73c00ac004300,0xfbff41003c00fd23,0x45008ccbfe800001
.quad 0x7bff39533e00bc00,0x303949800001bbac,0x8001800030603700,0xd55841dd80003b4d,0x8000b82c4300d168,0xfd23fd2280015855,0x4ce4f0004100d2b6,0x4e00c28e2800c882
.quad 0xc4a7800047813de0,0xd340d615bec55400,0x3758c7404300bb00,0xa4eb559c2f104e11,0xf00032c7d57c3d36,0x1159a206f553cd40,0xfc00be65522fbea0,0xcfd2e5f643003e00
.quad 0x81cbc90300004600,0xfd23374038002600,0x3800cf4376004464,0xd3d383ffbc00ac40,0x307d83ff9ec88001,0xc1b07d002e0883ff,0x8238cc007c00fc00,0x4e20c94efc004d60
.quad 0x348d3b5bbc005ce0,0x397752d0b1ac6919,0x4200d100c18cb041,0xd2f03d8483ff4300,0x320065507bff48a2,0x3e00fbff49008000,0x39803800fff1b887,0xcbafad60fbffc90b
.quad 0x31a07bffda3e3e78,0x30c003ffb9c73600,0x4a8b7200bd00cf86,0xcdde7bff38007e00,0xa600469dfbff0000,0x1c8d22cf29b49,0x45f2fd23ac00d7c0,0xd59f37ff4d8083ff
.quad 0x3a9b410050c23bcb,0xf3b03ff4500912a,0xb58b727b4a73dc02,0xc9af501a40007bff,0x7d007e004000796c,0x5312ffa0d20ad486,0x51802b5884008000,0x2e803370fbffc7df
.bss
.balign 64
out: .zero 12800
hex: .zero 25600
