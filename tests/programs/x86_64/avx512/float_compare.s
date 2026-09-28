.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm31,[rbx+192]
vmovdqu64 zmm8,[rbx+640]
kmovq k1,[rbx+128]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfpclassph k5,ymm8,179
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm14,[rbx+1152]
kmovq k1,[rbx+384]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasspd k5{k5},qword ptr [rbx+1408]{1to2},179
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm10,[rbx+896]
kmovq k1,[rbx+128]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vfpclasssh k5{k6},xmm10,245
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+384]
vmovdqu64 zmm4,[rbx+1408]
vmovdqu64 zmm21,[rbx+1408]
kmovq k1,[rbx+384]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vfpclasssd k5{k7},xmm21,16
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+320]
vmovdqu64 zmm3,[rbx+1984]
vmovdqu64 zmm24,[rbx+1792]
kmovq k1,[rbx+448]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcmpps k5{k2},zmm3,zmm24,9
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+384]
vmovdqu64 zmm2,[rbx+1536]
vmovdqu64 zmm7,[rbx+1920]
kmovq k1,[rbx+384]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcmpps k5,zmm2,zmm7,8
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+256]
vmovdqu64 zmm7,[rbx+1216]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomisd xmm0,xmm7,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+0]
vmovdqu64 zmm29,[rbx+1088]
kmovq k1,[rbx+192]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmppd k5{k4},xmm8,qword ptr [rbx+1408]{1to2},23
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+64]
vmovdqu64 zmm13,[rbx+768]
vmovdqu64 zmm25,[rbx+576]
kmovq k1,[rbx+0]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassph k5,zmmword ptr [rbx+704],154
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+448]
vmovdqu64 zmm5,[rbx+512]
kmovq k1,[rbx+448]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpph k5{k5},ymm30,ymmword ptr [rbx+832],14
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+192]
vmovdqu64 zmm5,[rbx+640]
vmovdqu64 zmm7,[rbx+640]
kmovq k1,[rbx+256]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassph k5,zmm7,60
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+192]
vmovdqu64 zmm2,[rbx+1152]
vmovdqu64 zmm1,[rbx+1472]
kmovq k1,[rbx+384]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vucomisd xmm2,qword ptr [rbx+1024]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+128]
vmovdqu64 zmm15,[rbx+1920]
vmovdqu64 zmm13,[rbx+1536]
kmovq k1,[rbx+256]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassps k5,dword ptr [rbx+1856]{1to16},70
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+128]
vmovdqu64 zmm26,[rbx+512]
kmovq k1,[rbx+64]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsh k5{k1},xmm3,xmm26,{sae},25
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+320]
vmovdqu64 zmm8,[rbx+1216]
vmovdqu64 zmm3,[rbx+1344]
kmovq k1,[rbx+64]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssd k5{k5},xmm3,49
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+64]
vmovdqu64 zmm29,[rbx+896]
vmovdqu64 zmm31,[rbx+704]
kmovq k1,[rbx+0]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5{k6},word ptr [rbx+576],145
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+192]
vmovdqu64 zmm0,[rbx+704]
vmovdqu64 zmm29,[rbx+768]
kmovq k1,[rbx+0]
kmovq k5,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcomish xmm0,xmm29,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+448]
vmovdqu64 zmm27,[rbx+704]
vmovdqu64 zmm22,[rbx+704]
kmovq k1,[rbx+320]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfpclasssh k5,xmm22,33
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+128]
vmovdqu64 zmm17,[rbx+704]
vmovdqu64 zmm23,[rbx+640]
kmovq k1,[rbx+64]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5{k1},xmm23,246
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+128]
vmovdqu64 zmm5,[rbx+1408]
kmovq k1,[rbx+64]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmppd k5,xmm1,qword ptr [rbx+1280]{1to2},15
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+384]
vmovdqu64 zmm18,[rbx+576]
vmovdqu64 zmm4,[rbx+576]
kmovq k1,[rbx+320]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vucomish xmm18,xmm4
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm15,[rbx+1664]
vmovdqu64 zmm1,[rbx+1984]
kmovq k1,[rbx+384]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vucomiss xmm15,dword ptr [rbx+1792]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+448]
vmovdqu64 zmm3,[rbx+1024]
vmovdqu64 zmm6,[rbx+1024]
kmovq k1,[rbx+256]
kmovq k7,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vucomisd xmm3,qword ptr [rbx+1216]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+128]
vmovdqu64 zmm15,[rbx+1856]
kmovq k1,[rbx+448]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm15,dword ptr [rbx+1856]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+0]
vmovdqu64 zmm31,[rbx+1088]
kmovq k1,[rbx+384]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vcmpsd k5{k2},xmm31,xmm31,21
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+384]
vmovdqu64 zmm25,[rbx+896]
vmovdqu64 zmm14,[rbx+704]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm25,xmm14,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+256]
vmovdqu64 zmm13,[rbx+1536]
vmovdqu64 zmm30,[rbx+1728]
kmovq k1,[rbx+64]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm13,xmm30,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm8,[rbx+768]
kmovq k1,[rbx+256]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm10,xmm8
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+256]
vmovdqu64 zmm30,[rbx+1984]
vmovdqu64 zmm7,[rbx+1920]
kmovq k1,[rbx+256]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassss k5{k7},xmm7,182
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+64]
vmovdqu64 zmm30,[rbx+832]
vmovdqu64 zmm22,[rbx+960]
kmovq k1,[rbx+320]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcmpph k5,xmm30,xmm22,15
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm17,[rbx+1152]
vmovdqu64 zmm24,[rbx+1344]
kmovq k1,[rbx+64]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfpclasspd k5{k7},zmm24,221
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+0]
vmovdqu64 zmm21,[rbx+576]
kmovq k1,[rbx+320]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassph k5,xmmword ptr [rbx+896],100
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+192]
vmovdqu64 zmm16,[rbx+1664]
vmovdqu64 zmm13,[rbx+1856]
kmovq k1,[rbx+320]
kmovq k3,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcomiss xmm16,xmm13,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+320]
vmovdqu64 zmm0,[rbx+896]
vmovdqu64 zmm13,[rbx+640]
kmovq k1,[rbx+0]
kmovq k3,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vucomish xmm0,xmm13
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+128]
vmovdqu64 zmm21,[rbx+1792]
kmovq k1,[rbx+320]
kmovq k2,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vucomiss xmm24,xmm21,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+64]
vmovdqu64 zmm25,[rbx+1408]
vmovdqu64 zmm31,[rbx+1472]
kmovq k1,[rbx+256]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcmpsd k5,xmm25,xmm31,{sae},13
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+320]
vmovdqu64 zmm26,[rbx+832]
vmovdqu64 zmm16,[rbx+832]
kmovq k1,[rbx+192]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfpclassph k5{k2},xmmword ptr [rbx+704],227
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+384]
vmovdqu64 zmm31,[rbx+640]
vmovdqu64 zmm11,[rbx+832]
kmovq k1,[rbx+256]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm31,xmm11
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+192]
vmovdqu64 zmm31,[rbx+1472]
vmovdqu64 zmm21,[rbx+1216]
kmovq k1,[rbx+256]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssd k5,xmm21,59
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+384]
vmovdqu64 zmm20,[rbx+1536]
vmovdqu64 zmm3,[rbx+1856]
kmovq k1,[rbx+192]
kmovq k3,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vucomiss xmm20,xmm3,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+128]
vmovdqu64 zmm29,[rbx+832]
vmovdqu64 zmm17,[rbx+832]
kmovq k1,[rbx+64]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassph k5,zmmword ptr [rbx+832],26
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+128]
vmovdqu64 zmm2,[rbx+1792]
vmovdqu64 zmm26,[rbx+1664]
kmovq k1,[rbx+320]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomiss xmm2,xmm26
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+128]
vmovdqu64 zmm24,[rbx+768]
vmovdqu64 zmm16,[rbx+576]
kmovq k1,[rbx+128]
kxorq k5,k5,k5
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfpclasssh k5,xmm16,250
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+448]
vmovdqu64 zmm22,[rbx+1088]
kmovq k1,[rbx+256]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasspd k5{k4},ymmword ptr [rbx+1280],12
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+384]
vmovdqu64 zmm25,[rbx+512]
vmovdqu64 zmm30,[rbx+640]
kmovq k1,[rbx+192]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsh k5{k2},xmm25,xmm30,{sae},8
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+0]
vmovdqu64 zmm27,[rbx+1984]
vmovdqu64 zmm16,[rbx+1536]
kmovq k1,[rbx+128]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfpclassps k5,xmm16,64
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+320]
vmovdqu64 zmm13,[rbx+1472]
vmovdqu64 zmm28,[rbx+1344]
kmovq k1,[rbx+320]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssd k5,xmm28,225
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+384]
vmovdqu64 zmm2,[rbx+768]
vmovdqu64 zmm27,[rbx+768]
kmovq k1,[rbx+256]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomish xmm2,xmm27
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+320]
kmovq k1,[rbx+384]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomisd xmm3,xmm3
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+384]
vmovdqu64 zmm12,[rbx+1088]
vmovdqu64 zmm28,[rbx+1280]
kmovq k1,[rbx+0]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfpclasssd k5,xmm28,252
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+256]
vmovdqu64 zmm15,[rbx+1408]
kmovq k1,[rbx+64]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfpclasspd k5,qword ptr [rbx+1216]{1to4},245
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm2,[rbx+640]
vmovdqu64 zmm29,[rbx+640]
kmovq k1,[rbx+256]
kmovq k5,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcomish xmm2,word ptr [rbx+768]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+448]
vmovdqu64 zmm30,[rbx+1472]
vmovdqu64 zmm12,[rbx+1024]
kmovq k1,[rbx+256]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsd k5{k7},xmm30,xmm12,{sae},4
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm1,[rbx+128]
vmovdqu64 zmm8,[rbx+1344]
vmovdqu64 zmm2,[rbx+1088]
kmovq k1,[rbx+320]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfpclasspd k5{k4},ymmword ptr [rbx+1408],231
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+384]
vmovdqu64 zmm3,[rbx+1664]
vmovdqu64 zmm1,[rbx+1920]
kmovq k1,[rbx+192]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfpclassss k5{k3},xmm1,56
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+64]
vmovdqu64 zmm9,[rbx+1088]
vmovdqu64 zmm20,[rbx+1472]
kmovq k1,[rbx+192]
kmovq k4,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcomisd xmm9,xmm20
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+64]
vmovdqu64 zmm8,[rbx+768]
vmovdqu64 zmm12,[rbx+704]
kmovq k1,[rbx+256]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vfpclasssh k5,xmm12,47
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+192]
vmovdqu64 zmm23,[rbx+1600]
vmovdqu64 zmm14,[rbx+1728]
kmovq k1,[rbx+320]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpps k5,zmm23,zmm14,14
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+256]
vmovdqu64 zmm26,[rbx+1536]
vmovdqu64 zmm20,[rbx+1984]
kmovq k1,[rbx+128]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm26,xmm20
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+320]
vmovdqu64 zmm15,[rbx+896]
vmovdqu64 zmm8,[rbx+832]
kmovq k1,[rbx+64]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfpclasssh k5{k5},xmm8,238
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+128]
vmovdqu64 zmm29,[rbx+1856]
kmovq k1,[rbx+384]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpps k5{k4},zmm18,dword ptr [rbx+1600]{1to16},26
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+64]
vmovdqu64 zmm4,[rbx+960]
vmovdqu64 zmm22,[rbx+960]
kmovq k1,[rbx+256]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfpclasssh k5,word ptr [rbx+896],47
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm20,[rbx+192]
vmovdqu64 zmm3,[rbx+1088]
vmovdqu64 zmm9,[rbx+1280]
kmovq k1,[rbx+64]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfpclasssd k5,xmm9,51
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+320]
vmovdqu64 zmm2,[rbx+768]
vmovdqu64 zmm25,[rbx+832]
kmovq k1,[rbx+128]
kmovq k5,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vucomish xmm2,xmm25
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+192]
vmovdqu64 zmm3,[rbx+512]
vmovdqu64 zmm22,[rbx+704]
kmovq k1,[rbx+128]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsh k5,xmm3,xmm22,21
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm8,[rbx+832]
vmovdqu64 zmm2,[rbx+576]
kmovq k1,[rbx+320]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpph k5,ymm8,word ptr [rbx+576]{1to16},21
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+448]
vmovdqu64 zmm30,[rbx+832]
vmovdqu64 zmm3,[rbx+640]
kmovq k1,[rbx+64]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcmpsh k5,xmm30,xmm3,{sae},12
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm2,[rbx+1088]
vmovdqu64 zmm26,[rbx+1344]
kmovq k1,[rbx+384]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsd k5,xmm2,qword ptr [rbx+1088],20
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+128]
vmovdqu64 zmm7,[rbx+1536]
vmovdqu64 zmm13,[rbx+1664]
kmovq k1,[rbx+384]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpps k5,ymm7,ymm13,31
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm26,[rbx+896]
vmovdqu64 zmm21,[rbx+832]
kmovq k1,[rbx+128]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm26,xmm21
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+128]
vmovdqu64 zmm2,[rbx+1984]
vmovdqu64 zmm27,[rbx+1728]
kmovq k1,[rbx+64]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassps k5,zmm27,4
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+384]
vmovdqu64 zmm10,[rbx+1280]
vmovdqu64 zmm15,[rbx+1216]
kmovq k1,[rbx+192]
kxorq k5,k5,k5
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcmpsd k5{k1},xmm10,xmm15,14
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+384]
vmovdqu64 zmm9,[rbx+1664]
kmovq k1,[rbx+384]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassps k5,zmm9,175
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+64]
vmovdqu64 zmm4,[rbx+1856]
vmovdqu64 zmm16,[rbx+1920]
kmovq k1,[rbx+128]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfpclassss k5,xmm16,40
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+192]
vmovdqu64 zmm8,[rbx+1216]
vmovdqu64 zmm15,[rbx+1024]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcomisd xmm8,xmm15
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+64]
vmovdqu64 zmm2,[rbx+1472]
vmovdqu64 zmm5,[rbx+1024]
kmovq k1,[rbx+128]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcmppd k5,ymm2,qword ptr [rbx+1280]{1to4},24
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+0]
vmovdqu64 zmm19,[rbx+1728]
vmovdqu64 zmm2,[rbx+1536]
kmovq k1,[rbx+256]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm19,xmm2,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm2,[rbx+896]
kmovq k1,[rbx+448]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsh k5{k5},xmm2,word ptr [rbx+576],17
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+256]
vmovdqu64 zmm16,[rbx+576]
vmovdqu64 zmm10,[rbx+768]
kmovq k1,[rbx+384]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vfpclasssh k5,xmm10,164
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+448]
vmovdqu64 zmm26,[rbx+1664]
kmovq k1,[rbx+192]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vfpclassps k5{k3},zmm26,205
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+64]
vmovdqu64 zmm4,[rbx+1152]
vmovdqu64 zmm13,[rbx+1088]
kmovq k1,[rbx+256]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpsd k5{k2},xmm4,xmm13,23
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+448]
vmovdqu64 zmm15,[rbx+1920]
vmovdqu64 zmm8,[rbx+1792]
kmovq k1,[rbx+0]
kxorq k5,k5,k5
mov dword ptr [rip+cw],40896
vldmxcsr [rip+cw]
vcmpss k5,xmm15,xmm8,5
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+128]
vmovdqu64 zmm16,[rbx+960]
vmovdqu64 zmm4,[rbx+960]
kmovq k1,[rbx+448]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5,xmm4,3
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+64]
vmovdqu64 zmm16,[rbx+1216]
vmovdqu64 zmm3,[rbx+1088]
kmovq k1,[rbx+128]
kmovq k2,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vucomisd xmm16,qword ptr [rbx+1024]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+128]
vmovdqu64 zmm12,[rbx+1024]
vmovdqu64 zmm27,[rbx+1472]
kmovq k1,[rbx+448]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vcmpsd k5{k7},xmm12,qword ptr [rbx+1280],15
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+384]
vmovdqu64 zmm16,[rbx+1344]
kmovq k1,[rbx+384]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcmpsd k5,xmm6,xmm16,2
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm17,[rbx+960]
kmovq k1,[rbx+448]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomish xmm14,xmm17
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+320]
vmovdqu64 zmm28,[rbx+1856]
vmovdqu64 zmm15,[rbx+1856]
kmovq k1,[rbx+128]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomiss xmm28,xmm15
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+320]
kmovq k1,[rbx+0]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomisd xmm13,xmm13
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+320]
vmovdqu64 zmm28,[rbx+1216]
vmovdqu64 zmm10,[rbx+1088]
kmovq k1,[rbx+320]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmppd k5{k6},zmm28,zmmword ptr [rbx+1408],27
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+128]
vmovdqu64 zmm0,[rbx+1920]
vmovdqu64 zmm28,[rbx+1920]
kmovq k1,[rbx+64]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vcmpss k5,xmm0,dword ptr [rbx+1728],6
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+0]
vmovdqu64 zmm14,[rbx+1664]
kmovq k1,[rbx+448]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm25,dword ptr [rbx+1600]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm22,[rbx+192]
vmovdqu64 zmm10,[rbx+512]
vmovdqu64 zmm30,[rbx+576]
kmovq k1,[rbx+128]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm10,xmm30
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+256]
vmovdqu64 zmm4,[rbx+1792]
vmovdqu64 zmm12,[rbx+1600]
kmovq k1,[rbx+320]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpss k5{k2},xmm4,xmm12,3
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+128]
vmovdqu64 zmm23,[rbx+1792]
vmovdqu64 zmm4,[rbx+1792]
kmovq k1,[rbx+256]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vcmpps k5,ymm23,dword ptr [rbx+1664]{1to8},23
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+0]
vmovdqu64 zmm24,[rbx+832]
vmovdqu64 zmm28,[rbx+768]
kmovq k1,[rbx+192]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5{k6},xmm28,242
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+448]
vmovdqu64 zmm23,[rbx+704]
vmovdqu64 zmm20,[rbx+704]
kmovq k1,[rbx+0]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfpclassph k5{k6},ymm20,153
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+0]
vmovdqu64 zmm15,[rbx+1664]
vmovdqu64 zmm9,[rbx+1600]
kmovq k1,[rbx+384]
kmovq k2,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vcomiss xmm15,xmm9,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+0]
vmovdqu64 zmm7,[rbx+896]
vmovdqu64 zmm31,[rbx+512]
kmovq k1,[rbx+128]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcmpsh k5,xmm7,xmm31,{sae},2
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+448]
kmovq k1,[rbx+320]
kmovq k7,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpps k5{k7},zmm5,zmm5,22
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+0]
vmovdqu64 zmm15,[rbx+512]
vmovdqu64 zmm13,[rbx+704]
kmovq k1,[rbx+384]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vcmpph k5{k2},zmm15,zmm13,{sae},15
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+64]
vmovdqu64 zmm9,[rbx+1024]
vmovdqu64 zmm31,[rbx+1280]
kmovq k1,[rbx+448]
kmovq k3,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vcmpsd k5,xmm9,qword ptr [rbx+1280],29
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+320]
vmovdqu64 zmm31,[rbx+832]
vmovdqu64 zmm2,[rbx+896]
kmovq k1,[rbx+64]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vucomish xmm31,xmm2,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+384]
vmovdqu64 zmm25,[rbx+1216]
vmovdqu64 zmm26,[rbx+1152]
kmovq k1,[rbx+448]
kmovq k2,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vucomisd xmm25,xmm26
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+256]
vmovdqu64 zmm7,[rbx+1920]
vmovdqu64 zmm10,[rbx+1536]
kmovq k1,[rbx+384]
kmovq k5,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vcmpps k5,zmm7,zmm10,2
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+384]
vmovdqu64 zmm28,[rbx+1536]
vmovdqu64 zmm7,[rbx+1728]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vcomiss xmm28,xmm7
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm22,[rbx+512]
vmovdqu64 zmm31,[rbx+576]
kmovq k1,[rbx+64]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomish xmm22,word ptr [rbx+896]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+192]
kmovq k1,[rbx+384]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcomish xmm31,xmm31
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+448]
vmovdqu64 zmm30,[rbx+1152]
vmovdqu64 zmm31,[rbx+1024]
kmovq k1,[rbx+128]
kmovq k3,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vucomisd xmm30,xmm31
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+192]
vmovdqu64 zmm31,[rbx+768]
vmovdqu64 zmm6,[rbx+640]
kmovq k1,[rbx+448]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5{k6},xmm6,11
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+128]
vmovdqu64 zmm9,[rbx+1152]
vmovdqu64 zmm8,[rbx+1280]
kmovq k1,[rbx+0]
kxorq k5,k5,k5
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfpclasspd k5,xmmword ptr [rbx+1408],184
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+0]
vmovdqu64 zmm16,[rbx+704]
vmovdqu64 zmm17,[rbx+832]
kmovq k1,[rbx+320]
kmovq k4,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vfpclasssh k5{k4},word ptr [rbx+896],205
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+320]
vmovdqu64 zmm27,[rbx+1472]
vmovdqu64 zmm12,[rbx+1152]
kmovq k1,[rbx+128]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasspd k5{k6},zmm12,185
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+448]
vmovdqu64 zmm15,[rbx+704]
vmovdqu64 zmm31,[rbx+896]
kmovq k1,[rbx+0]
kmovq k6,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfpclasssh k5{k6},word ptr [rbx+896],219
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+0]
kmovq k1,[rbx+384]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomisd xmm25,xmm25
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+320]
vmovdqu64 zmm13,[rbx+1856]
vmovdqu64 zmm10,[rbx+1728]
kmovq k1,[rbx+64]
kmovq k2,k1
mov dword ptr [rip+cw],16256
vldmxcsr [rip+cw]
vucomiss xmm13,xmm10,{sae}
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm31,[rbx+0]
vmovdqu64 zmm7,[rbx+1984]
vmovdqu64 zmm24,[rbx+1856]
kmovq k1,[rbx+64]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vucomiss xmm7,dword ptr [rbx+1600]
pushfq
pop rcx
and ecx,0x8d5
mov [rdi],rcx
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+448]
vmovdqu64 zmm2,[rbx+832]
vmovdqu64 zmm25,[rbx+768]
kmovq k1,[rbx+64]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclasssh k5{k2},xmm25,247
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+320]
vmovdqu64 zmm12,[rbx+1984]
vmovdqu64 zmm26,[rbx+1920]
kmovq k1,[rbx+320]
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfpclassps k5,xmm26,153
kmovq [rdi+64],k5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+128]
vmovdqu64 zmm22,[rbx+1792]
vmovdqu64 zmm18,[rbx+1920]
kmovq k1,[rbx+64]
kmovq k2,k1
kxorq k5,k5,k5
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vcmpss k5,xmm22,xmm18,24
kmovq [rdi+64],k5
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
.quad 0x3c3efa8591ab6a08,0xffffffffffffffff,0x97fd1c5892d695c9,0xb2e8d36eaadc57e7,0x0,0x567a38b79555b0ac,0xdc10a0f5237664b3,0xf92a9baf90ad2873
.quad 0xc5deaa1e6594f2be,0x3e7923380000000,0xffffffff431e39c8,0x806fd443c6af5f91,0x7e90b7f5bc8bf0fd,0x80000000aaf3574f,0xffffffff400c2cf9,0x17a188ba6056d35f
.quad 0x800000003671b7b1,0x33e71b0000000000,0x7471855b,0xebb1088d241525e9,0x290e18da7c0471e9,0x7a18cc0480000000,0x66ea345658a7b9cf,0xce687247a7732f8
.quad 0x0,0xe7648ff86ff1c61e,0x8012feb470315ccf,0x7ac38d63fb3d3f7c,0x5c6aa787865279c3,0x762726821b289155,0x66946be41a35e2b5,0xc4849fbdfceb39b1
.quad 0x862d45db1bceffff,0xac93fdde00007222,0x153d00008000c410,0xe270519f90268000,0x5930edfa82de4744,0x108a6fdaaae70000,0x15970000457a35fc,0xffffbe39c6e25fab
.quad 0xffffffffffffffff,0x8b6dee678eb1946b,0xadf46f6fbf253294,0x0,0xc46fa903a04b3427,0xf5dd0f4c6b169749,0x18822fbae91f3406,0x87fae621d2afae8a
.quad 0x43ef02deb99d2f74,0x7d4d1e3339ad75c2,0xe71d5689602980e4,0x7f8594fc,0xa181065c19d6798f,0xb287f532,0x74124f4e7ad60748,0x6b0298b800000000
.quad 0x2b55b13ebcbf6de7,0x72e545cfb6fd30b9,0xbf918abf29d0230d,0x8066b9a4247b474f,0xb50f7b285220e629,0x3e254bc19da8ba8d,0x54f84e5f674edb16,0xbbc050f10c43a3e1
.quad 0xd603fbff4f0c370a,0x7bff3c005075d72a,0x56554f4003fffe01,0xc6a038004c004650,0xbda54990b5e1c1c0,0x1ad73428ad403225,0x5050350028c648d7,0xba00ab973fefb31a
.quad 0xfbfffff9f640be18,0x1abc0fbffd338,0xad7351acc2487c00,0xb00d508048184100,0xbca8b20056134705,0xfd2353724500cfdc,0x3eddc730c79536e2,0xb160840038000000
.quad 0x7bff49004c663a80,0x4a00d1b021a07cbf,0xa0f8c3005d74fd23,0xbfc0b59600010bb1,0xfbff8400d5856972,0xb44e8d55cc00fe01,0x54c94a007b003f00,0x17bff0000b3fa
.quad 0xa4f43e000001fd23,0x4500d680c2204900,0x43e53800c2883800,0xb186ad1f83ffcbbe,0x380083ff0400f4d3,0xbfde7660e232cfc8,0x4f80b4cc2ded5180,0x379c40e5fd239346
.quad 0x5115ceba41008000,0x54b93800c7f6fbff,0x38238001afca8001,0xc9034a00c048ad04,0xfbff3cc848904cf3,0xc4d3cf35fcb9523d,0xb5a2410031344000,0xdb8bcf00040043c0
.quad 0x25d30cc00001ac00,0xcc7eca437bfffbff,0x3d803f9ccf7b5cdc,0x80013e003900d300,0xdd11380038007fe7,0xc5a356ee680003ff,0xcc744420c820e8d8,0x3400c33f3e004a2a
.quad 0xfe013f0c03ffd500,0x8000fbffbcb73af1,0xb6001d5dd59340a0,0x7a663531c0f03c00,0x37003800d7e9ae00,0x7f7645003800b856,0x8000b9587d00d7e0,0x7d003800ae7d8001
.quad 0x80004600fbffc7c3,0x8001d1000e3cd0ef,0xc7a68c004f00bcda,0x41d1b98f42c0b200,0x5c6e39022db75160,0xc7809e80817a756d,0xc2b040004100d130,0x4980af737e005749
.quad 0xbfebe1c8a9a30ea2,0xc0260f12a020ea8b,0x3ff0000000000000,0x36a0000000000000,0x3ff8000000000000,0x40effc0000000000,0xc0431056c06cd989,0xbfd4a65d17b861eb
.quad 0x3ff0000000000000,0xc15880c857b790f9,0x40ac000000000000,0xc042000000000000,0x400f40dadde5d3a8,0x41f0000000000000,0xbff0000000000000,0xbff917a1135a2468
.quad 0x3ffe400000000000,0xc012f11b91c3d82e,0x3fb2fa704f4c02ce,0x43e0000000000000,0xc050e9cc4eaa15c2,0x41f0000000000000,0xfff4000000000001,0xc3e0000000000000
.quad 0x800fffffffffffff,0x404adcd05dc68818,0x402625fa1e54c8e1,0xe642dcca56dfa103,0xbff0000000000000,0xc0287f93d5ecadb9,0xbffe2564025e77ab,0x1452000000000000
.quad 0xbfcc000000000000,0xfffffffffffff,0x400acf74735c57ea,0x40effc0000000000,0xbfa4000000000000,0x3f0ff80000000000,0x401059bc6dc258a0,0x1
.quad 0xfff0000000000000,0x402a6cc52969983d,0x4039800000000000,0x3ffd24bd36947119,0x40effc0000000000,0xc0509d5b5f9dde26,0xc0333bcdb1e946b7,0x3fa0743413bf3398
.quad 0xbfb7200000000000,0x3f74e96f0437c14f,0x0,0x4004000000000000,0xc06d000000000000,0x10000000000000,0x3fd7800000000000,0xbfcf684124458e21
.quad 0xbf3d800000000000,0x3fc0000000000000,0x36a0000000000000,0xc038000000000000,0x403e400000000000,0xfff8000000012345,0x7ff8000000000000,0x8010000000000000
.quad 0x4973b7dfc091048a,0xb7cd7b8a40700000,0x5f000000be640000,0x1c24a6a7b,0x41b2f2b43ed51714,0x8080000000000000,0x7f7fffff80000000,0x4191fd27bfd41244
.quad 0x41b548d43a1a0000,0x387fc0003ff20000,0x3e19dfaa7f812345,0x7f7fffff30059f3b,0x7f7fffff3f000000,0x477fe000cf000000,0xe4d7b9483e400000,0xc74400001cf9ecb2
.quad 0x8956000042cf5ab6,0xbde00000c165ddf3,0x8080000040600000,0x3de6ca3abf800000,0xf7a0000042000000,0x439578c8007fffff,0x477fe000bf800000,0xcf0000003f000000
.quad 0x477fe000c0a8a946,0xbee51b313f60071b,0x141441cde,0x3300000048000000,0xff80000042fb1e35,0x807fffffc162a887,0x477fe0004b550000,0xbea2117a25000000
.quad 0xc85007b34f000000,0x4239f0f3477fe000,0x410c0000c1e1958f,0x41a81be77f7fffff,0xc1500000bbb614a3,0xbde37c8dbdc69106,0x7fffff40200000,0x3f800000c22d1860
.quad 0x89800003fde5b0e,0xbfc800006aa00000,0x80000000bd800000,0x387fc00042f19b87,0xbd8912d4bf2ad9d6,0xc1d2b85fbf160000,0xbdedf8e3c2e8de57,0xc3f993a1406fc13e
.quad 0x42b8000080800000,0x7f812345c1800000,0xb9960000cba00000,0xc0d050837f812345,0x404000003f3e4ee2,0xff7fffff3f77d0e0,0xc1000000c2600000,0x3ee800003f340000
.quad 0xffc1234588c7aadb,0x3f199629c05d718f,0x2be0000040200000,0x7f8123453f940000,0x40360000c12aedfb,0x42b80000caff123a,0xff8000004683b671,0x8000000148f40000
.bss
.balign 64
out: .zero 15360
hex: .zero 30720
