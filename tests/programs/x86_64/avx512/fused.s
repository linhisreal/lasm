.intel_syntax noprefix
.globl _start
.globl main
.text
_start:
main:
lea rbx,[rip+pool]
lea rdi,[rip+out]
vmovdqu64 zmm16,[rbx+128]
vmovdqu64 zmm14,[rbx+192]
vmovdqu64 zmm8,[rbx+320]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsubadd213ph zmm16{k4}{z},zmm14,zmm8
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm12,[rbx+1216]
vmovdqu64 zmm29,[rbx+1024]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsubadd132pd zmm12,zmm12,zmm29
vmovdqu64 [rdi],zmm12
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+128]
vmovdqu64 zmm10,[rbx+0]
vmovdqu64 zmm31,[rbx+320]
kmovq k1,[rbx+960]
kmovq k5,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vfmsub132sh xmm7,xmm10,xmm31,{ru-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+448]
vmovdqu64 zmm22,[rbx+448]
vmovdqu64 zmm21,[rbx+64]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfmadd231ph zmm7,zmm22,zmm21,{rd-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm7,[rbx+1088]
vmovdqu64 zmm26,[rbx+1472]
vmovdqu64 zmm21,[rbx+1216]
kmovq k1,[rbx+704]
kmovq k3,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfmsub213sd xmm7,xmm26,xmm21,{ru-sae}
vmovdqu64 [rdi],zmm7
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm28,[rbx+1344]
vmovdqu64 zmm9,[rbx+1088]
vmovdqu64 zmm3,[rbx+1280]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub132sd xmm28,xmm9,qword ptr [rbx+1408]
vmovdqu64 [rdi],zmm28
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+256]
vmovdqu64 zmm24,[rbx+256]
vmovdqu64 zmm6,[rbx+448]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmadd231sh xmm5,xmm24,xmm6
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1152]
vmovdqu64 zmm15,[rbx+1280]
vmovdqu64 zmm16,[rbx+1344]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmsub231pd ymm30{k5},ymm15,ymmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+1408]
vmovdqu64 zmm8,[rbx+1216]
vmovdqu64 zmm6,[rbx+1344]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfmaddsub213pd zmm11{k6},zmm8,zmm6
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm15,[rbx+1408]
vmovdqu64 zmm5,[rbx+1216]
vmovdqu64 zmm4,[rbx+1152]
kmovq k1,[rbx+768]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddsub132pd zmm15{k7},zmm5,zmmword ptr [rbx+1472]
vmovdqu64 [rdi],zmm15
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm14,[rbx+1280]
vmovdqu64 zmm31,[rbx+1088]
vmovdqu64 zmm30,[rbx+1216]
kmovq k1,[rbx+960]
kmovq k6,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfmaddsub132pd xmm14{k6},xmm31,qword ptr [rbx+1472]{1to2}
vmovdqu64 [rdi],zmm14
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+384]
vmovdqu64 zmm24,[rbx+320]
vmovdqu64 zmm27,[rbx+192]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub213ph xmm0{k3}{z},xmm24,xmmword ptr [rbx+0]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+1152]
vmovdqu64 zmm7,[rbx+1408]
vmovdqu64 zmm19,[rbx+1024]
kmovq k1,[rbx+704]
kmovq k7,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfmaddsub213pd zmm21{k7},zmm7,qword ptr [rbx+1152]{1to8}
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm4,[rbx+1664]
vmovdqu64 zmm1,[rbx+1664]
vmovdqu64 zmm7,[rbx+1984]
kmovq k1,[rbx+576]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmsub231ps zmm4{k5},zmm1,dword ptr [rbx+1920]{1to16}
vmovdqu64 [rdi],zmm4
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+256]
vmovdqu64 zmm28,[rbx+256]
vmovdqu64 zmm0,[rbx+256]
kmovq k1,[rbx+512]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmadd132ph zmm11{k5},zmm28,zmm0
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+192]
vmovdqu64 zmm14,[rbx+64]
vmovdqu64 zmm11,[rbx+256]
kmovq k1,[rbx+832]
kmovq k6,k1
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfmadd231ph zmm9{k6}{z},zmm14,zmmword ptr [rbx+448]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+192]
vmovdqu64 zmm5,[rbx+448]
vmovdqu64 zmm23,[rbx+128]
kmovq k1,[rbx+960]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfmsubadd231ph xmm24,xmm5,xmm23
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+64]
vmovdqu64 zmm9,[rbx+256]
vmovdqu64 zmm15,[rbx+320]
kmovq k1,[rbx+768]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmadd213ph ymm17,ymm9,ymm15
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+1472]
vmovdqu64 zmm27,[rbx+1216]
vmovdqu64 zmm12,[rbx+1280]
kmovq k1,[rbx+832]
kmovq k5,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vfnmadd132sd xmm9{k5},xmm27,xmm12
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm21,[rbx+448]
vmovdqu64 zmm4,[rbx+320]
vmovdqu64 zmm25,[rbx+0]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfmsubadd132ph xmm21{k7},xmm4,xmm25
vmovdqu64 [rdi],zmm21
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+64]
vmovdqu64 zmm20,[rbx+320]
vmovdqu64 zmm16,[rbx+384]
kmovq k1,[rbx+576]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmadd231sh xmm0{k4},xmm20,xmm16,{ru-sae}
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm27,[rbx+64]
vmovdqu64 zmm26,[rbx+256]
vmovdqu64 zmm6,[rbx+128]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmadd132sh xmm27{k1}{z},xmm26,xmm6,{ru-sae}
vmovdqu64 [rdi],zmm27
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1280]
vmovdqu64 zmm25,[rbx+1408]
vmovdqu64 zmm19,[rbx+1024]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmadd213pd zmm6,zmm25,zmm19
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+1792]
vmovdqu64 zmm15,[rbx+1600]
vmovdqu64 zmm9,[rbx+1792]
kmovq k1,[rbx+704]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub132ps xmm5{k1},xmm15,xmm9
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1856]
vmovdqu64 zmm27,[rbx+1664]
vmovdqu64 zmm30,[rbx+1728]
kmovq k1,[rbx+960]
kmovq k2,k1
mov dword ptr [rip+cw],32640
vldmxcsr [rip+cw]
vfnmadd213ps xmm25{k2},xmm27,xmm30
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+1216]
vmovdqu64 zmm4,[rbx+1024]
vmovdqu64 zmm29,[rbx+1216]
kmovq k1,[rbx+576]
kmovq k6,k1
mov dword ptr [rip+cw],24512
vldmxcsr [rip+cw]
vfmadd231pd ymm0{k6}{z},ymm4,ymm29
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+256]
vmovdqu64 zmm4,[rbx+128]
vmovdqu64 zmm0,[rbx+448]
kmovq k1,[rbx+640]
kmovq k7,k1
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfmsub132ph zmm2,zmm4,zmmword ptr [rbx+128]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm13,[rbx+128]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfnmsub132sh xmm11,xmm13,word ptr [rbx+384]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm3,[rbx+192]
vmovdqu64 zmm25,[rbx+0]
vmovdqu64 zmm6,[rbx+448]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfmaddsub132ph xmm3{k5},xmm25,xmm6
vmovdqu64 [rdi],zmm3
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm0,[rbx+1152]
vmovdqu64 zmm29,[rbx+1152]
vmovdqu64 zmm20,[rbx+1088]
kmovq k1,[rbx+576]
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfmadd213sd xmm0{k1},xmm29,qword ptr [rbx+1024]
vmovdqu64 [rdi],zmm0
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+384]
vmovdqu64 zmm7,[rbx+256]
vmovdqu64 zmm13,[rbx+0]
kmovq k1,[rbx+640]
mov dword ptr [rip+cw],24448
vldmxcsr [rip+cw]
vfnmsub132ph ymm30,ymm7,ymm13
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+128]
vmovdqu64 zmm0,[rbx+384]
vmovdqu64 zmm27,[rbx+192]
kmovq k1,[rbx+704]
kmovq k2,k1
mov dword ptr [rip+cw],57280
vldmxcsr [rip+cw]
vfnmsub231ph xmm10,xmm0,xmmword ptr [rbx+256]
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+1152]
vmovdqu64 zmm0,[rbx+1216]
kmovq k1,[rbx+896]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmadd231sd xmm18,xmm18,qword ptr [rbx+1344]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm2,[rbx+1728]
vmovdqu64 zmm31,[rbx+1920]
vmovdqu64 zmm9,[rbx+1536]
kmovq k1,[rbx+768]
kmovq k3,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfmadd231ps xmm2{k3}{z},xmm31,xmmword ptr [rbx+1920]
vmovdqu64 [rdi],zmm2
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm9,[rbx+448]
vmovdqu64 zmm24,[rbx+128]
vmovdqu64 zmm27,[rbx+320]
kmovq k1,[rbx+512]
kmovq k6,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub213sh xmm9,xmm24,word ptr [rbx+384]
vmovdqu64 [rdi],zmm9
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm18,[rbx+1216]
vmovdqu64 zmm23,[rbx+1280]
vmovdqu64 zmm17,[rbx+1024]
kmovq k1,[rbx+512]
kmovq k4,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfmadd231sd xmm18,xmm23,qword ptr [rbx+1088]
vmovdqu64 [rdi],zmm18
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm25,[rbx+1216]
vmovdqu64 zmm31,[rbx+1408]
kmovq k1,[rbx+576]
kmovq k7,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfmsubadd213pd ymm25{k7}{z},ymm31,ymm31
vmovdqu64 [rdi],zmm25
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+1984]
vmovdqu64 zmm6,[rbx+1920]
vmovdqu64 zmm30,[rbx+1856]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfmadd132ss xmm8{k2}{z},xmm6,xmm30,{rz-sae}
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1216]
vmovdqu64 zmm16,[rbx+1024]
vmovdqu64 zmm31,[rbx+1472]
kmovq k1,[rbx+832]
kmovq k3,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfmaddsub231pd xmm30{k3}{z},xmm16,xmmword ptr [rbx+1280]
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1408]
vmovdqu64 zmm10,[rbx+1024]
vmovdqu64 zmm7,[rbx+1216]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddsub132pd zmm16,zmm10,qword ptr [rbx+1216]{1to8}
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm6,[rbx+1088]
vmovdqu64 zmm27,[rbx+1472]
vmovdqu64 zmm29,[rbx+1216]
kmovq k1,[rbx+640]
kmovq k2,k1
mov dword ptr [rip+cw],65472
vldmxcsr [rip+cw]
vfnmsub213sd xmm6{k2},xmm27,xmm29
vmovdqu64 [rdi],zmm6
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm29,[rbx+1152]
vmovdqu64 zmm3,[rbx+1088]
vmovdqu64 zmm4,[rbx+1344]
kmovq k1,[rbx+576]
kmovq k3,k1
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfnmsub213sd xmm29{k3}{z},xmm3,xmm4,{rn-sae}
vmovdqu64 [rdi],zmm29
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+1152]
vmovdqu64 zmm7,[rbx+1088]
vmovdqu64 zmm13,[rbx+1024]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmsub213sd xmm5,xmm7,xmm13,{ru-sae}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1792]
vmovdqu64 zmm3,[rbx+1792]
vmovdqu64 zmm18,[rbx+1536]
kmovq k1,[rbx+768]
kmovq k2,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfnmsub213ss xmm16{k2},xmm3,xmm18
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm8,[rbx+256]
vmovdqu64 zmm15,[rbx+448]
vmovdqu64 zmm23,[rbx+448]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],57216
vldmxcsr [rip+cw]
vfnmsub231ph ymm8{k1}{z},ymm15,word ptr [rbx+320]{1to16}
vmovdqu64 [rdi],zmm8
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+192]
vmovdqu64 zmm25,[rbx+64]
vmovdqu64 zmm26,[rbx+384]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddsub213ph xmm23{k4},xmm25,xmm26
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm24,[rbx+64]
vmovdqu64 zmm18,[rbx+320]
vmovdqu64 zmm21,[rbx+128]
kmovq k1,[rbx+576]
kmovq k4,k1
mov dword ptr [rip+cw],32704
vldmxcsr [rip+cw]
vfmaddsub213ph zmm24{k4},zmm18,zmm21,{rd-sae}
vmovdqu64 [rdi],zmm24
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm10,[rbx+1152]
vmovdqu64 zmm0,[rbx+1408]
vmovdqu64 zmm11,[rbx+1408]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmsub132sd xmm10,xmm0,xmm11
vmovdqu64 [rdi],zmm10
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm30,[rbx+1792]
vmovdqu64 zmm3,[rbx+1792]
vmovdqu64 zmm1,[rbx+1920]
kmovq k1,[rbx+960]
mov dword ptr [rip+cw],40832
vldmxcsr [rip+cw]
vfnmadd231ps ymm30,ymm3,ymmword ptr [rbx+1728]
vmovdqu64 [rdi],zmm30
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+1152]
vmovdqu64 zmm10,[rbx+1344]
vmovdqu64 zmm3,[rbx+1024]
kmovq k1,[rbx+512]
kmovq k3,k1
mov dword ptr [rip+cw],16320
vldmxcsr [rip+cw]
vfmaddsub132pd zmm17{k3},zmm10,qword ptr [rbx+1216]{1to8}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm11,[rbx+320]
vmovdqu64 zmm7,[rbx+192]
vmovdqu64 zmm6,[rbx+192]
kmovq k1,[rbx+512]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddsub213ph zmm11,zmm7,zmmword ptr [rbx+384]
vmovdqu64 [rdi],zmm11
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm19,[rbx+64]
vmovdqu64 zmm30,[rbx+384]
kmovq k1,[rbx+576]
kmovq k2,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub231ph ymm19{k2}{z},ymm19,word ptr [rbx+384]{1to16}
vmovdqu64 [rdi],zmm19
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm26,[rbx+320]
vmovdqu64 zmm8,[rbx+448]
vmovdqu64 zmm23,[rbx+64]
kmovq k1,[rbx+896]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmaddsub132ph ymm26{k5},ymm8,ymm23
vmovdqu64 [rdi],zmm26
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm16,[rbx+1088]
vmovdqu64 zmm17,[rbx+1216]
vmovdqu64 zmm2,[rbx+1408]
kmovq k1,[rbx+832]
kmovq k7,k1
mov dword ptr [rip+cw],49088
vldmxcsr [rip+cw]
vfmadd213sd xmm16{k7}{z},xmm17,xmm2
vmovdqu64 [rdi],zmm16
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm17,[rbx+1088]
vmovdqu64 zmm4,[rbx+1344]
vmovdqu64 zmm2,[rbx+1088]
kmovq k1,[rbx+704]
kmovq k5,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsub132sd xmm17{k5},xmm4,xmm2,{ru-sae}
vmovdqu64 [rdi],zmm17
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm23,[rbx+1856]
vmovdqu64 zmm17,[rbx+1856]
vmovdqu64 zmm21,[rbx+1664]
kmovq k1,[rbx+960]
kmovq k7,k1
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfnmadd231ss xmm23,xmm17,xmm21,{rn-sae}
vmovdqu64 [rdi],zmm23
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1408]
vmovdqu64 zmm31,[rbx+1408]
vmovdqu64 zmm5,[rbx+1344]
kmovq k1,[rbx+640]
kmovq k4,k1
mov dword ptr [rip+cw],65408
vldmxcsr [rip+cw]
vfmsub213sd xmm13,xmm31,xmm5,{rz-sae}
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm5,[rbx+0]
vmovdqu64 zmm15,[rbx+64]
vmovdqu64 zmm2,[rbx+64]
kmovq k1,[rbx+896]
kmovq k2,k1
mov dword ptr [rip+cw],49024
vldmxcsr [rip+cw]
vfmadd213ph xmm5{k2}{z},xmm15,word ptr [rbx+384]{1to8}
vmovdqu64 [rdi],zmm5
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+256]
vmovdqu64 zmm11,[rbx+448]
vmovdqu64 zmm7,[rbx+64]
kmovq k1,[rbx+768]
kmovq k4,k1
mov dword ptr [rip+cw],8128
vldmxcsr [rip+cw]
vfnmsub213sh xmm13,xmm11,xmm7
vmovdqu64 [rdi],zmm13
vstmxcsr [rdi+72]
add rdi,128
vmovdqu64 zmm13,[rbx+1024]
vmovdqu64 zmm2,[rbx+1024]
vmovdqu64 zmm6,[rbx+1088]
kmovq k1,[rbx+832]
mov dword ptr [rip+cw],8064
vldmxcsr [rip+cw]
vfmsubadd132pd zmm13,zmm2,zmmword ptr [rbx+1408]
vmovdqu64 [rdi],zmm13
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
.quad 0x1fd237bff4c00,0x3231ccb033024100,0x548030e13c30d6b7,0x41008001d6e25320,0xbc00ac58470b8000,0xbc00fc00fbffb5b0,0x3e00c800fc003000,0x44b004002dd83470
.quad 0xfe01be007d00515c,0x8400bc00bc0035d7,0xfd233604cdf33030,0xbc00735053004200,0x3c007e0052133880,0x4c48c4807d00be00,0x11a9fda04500bce8,0xce60ad2fba8a3450
.quad 0x4b402e0000018000,0x30259b8f80011594,0xbc004100d600ca04,0xaf80835b3c002d60,0xc0407bffc94136f6,0xacf9afd27d003909,0xf2d12c3a57df0001,0xae7ac0003c003bb9
.quad 0x44009cb600000000,0xc8cc5524ae45bb00,0xd070500000013686,0x3fe030a47d00340f,0x3a96c4803a4c264f,0x13c0040248400,0xaef70796adb9465b,0xb0005063ffe33200
.quad 0xebe7d140c000b913,0xc96fff1488807fd7,0x480041001f8032ec,0x1430c38347d00,0xbc00b9a280018000,0x9100c0072c800e00,0xfd294fddbc00d660,0xc727d55f3e0052d3
.quad 0x28700400e280d71a,0x380049dfd6e8e131,0x8000ae6783ff35c0,0xc623ce007c00c6df,0x5a8051ba45003380,0xbd40fc9c3c00fbff,0xfbff34c2c7c08001,0x7bff2d576934e200
.quad 0x40afc2e94300c200,0x800147152f673b9d,0x3f424300ca400000,0xc8c04500402a7e00,0x8e16ceb0cfa0,0x48f541627c0045e0,0x3e8053a5b100f47f,0x1a99b0004e0003ff
.quad 0x7e00ae8003ff4000,0xf224c74746a95e80,0xfe0143003a3318d1,0x71f03a3245403bf1,0x2c600fc05b997e4a,0xbc00af985610,0x3bc8519dd1803ab5,0x430003ff04000400
.quad 0x406fb400364b6000,0x8d803da9ff600cff,0xe9002f9b95ff00ee,0xab8036290085de16,0x550066e8ffe83390,0x35975eff00f0ce37,0xc70420542f314be2,0x5a2030721eff2b91
.quad 0xff78fff26f80a433,0x80e06fbfb94e5bff,0x156fc003e489b42,0x1562f02e623c52c4,0xd48209ff8001733b,0xb2db008fff08af53,0xda49594c30029192,0x3d08800a65353a0b
.quad 0x19ffa7efb1ffabfe,0xa5a1d28060e1cbc5,0x3d28ffd3d6ffa5ff,0xa4da8080b6008023,0xff00005eff732602,0xd02d120e08ff00f0,0x27fd4dc8ff73e8ae,0xca59b58090f113ae
.quad 0xbaa5132850b53213,0x30c400002d6e0000,0xd9110000ca5cf5fe,0x9c850000ba41c9e4,0xc468d6c9fa15,0x3ba03fd30c468000,0x8a4d6173b0cc70c9,0x5339eb47b5e8
.quad 0x963323a880009973,0x1810345627f8,0x119db541979a2679,0x935effffe2fe56f0,0xe8bd8c088e94992d,0x7c6f442a188e5cec,0x6ac08ac419a19414,0x76d559ea219f5000
.quad 0x4ffb1a0dc842f5be,0x0,0x5acd9da829a8fb83,0x558518199eea6d50,0x7f5656d0fb38fb4f,0x7311e5a60be62005,0xffffffffffffffff,0x405d9346f1e76a04
.quad 0x5807897eaf32e84,0xde2ff53bee8820,0x31000494d929e003,0xdfd4addae5ffff47,0xd2803fcecca2802b,0x1def9ab3cc6a004c,0x4a2528e4f03a0001,0xab289934d187ffb5
.quad 0xffffffffffffffff,0xd2cf012948e59d2f,0x7e7cd03ba3989975,0xc6459117415755c2,0x9b73d33f6a2e8ecf,0x37b344f6c364343,0x8bbde62ace124688,0x17637e7bd34d0433
.quad 0xbfcbc547c93b4ab2,0xc0149b16a187cf96,0xbfbd368a5fc3e02f,0xfffffffffffff,0x4004000000000000,0xfff8000000012345,0x0,0x3fbc094de4be39b4
.quad 0x402e000000000000,0x411469fcb84d1fca,0x0,0x43e0000000000000,0xc045000000000000,0x7ff0000000012345,0x8000000000000001,0x3fe0000000000000
.quad 0x43f0000000000000,0x43f0000000000000,0x10000000000000,0x7ff0000000000000,0xc021b9d9709d0a8d,0xffefffffffffffff,0xc02aab040fea0c73,0x41112487b9ec605f
.quad 0x3f9f400000000000,0x407a000000000000,0xbfc2092ea166c6da,0x7fefffffffffffff,0x8000000000000000,0xbff394190d5151e6,0xbfba25afbf53547b,0x3fffd471d7323bc3
.quad 0x40d1f3a1bbdbdb51,0xc1e0000000000000,0x44fba9dfe1a4e33e,0x403f56e284c63058,0x402607131326add2,0x3ff1400000000000,0x800fffffffffffff,0xc025db4b1b9f9229
.quad 0x4018000000000000,0x3fd5000000000000,0xffefffffffffffff,0xbf09a00000000000,0x38985f6267ffcb6,0x4016800000000000,0xbff3ae374b80bb4e,0xffefffffffffffff
.quad 0x4043000000000000,0xc01f4189abe2ec05,0x3ff0000000000000,0x40effc0000000000,0x41e0000000000000,0x417388c867858ef2,0x34ec800000000000,0x7ff8000000000000
.quad 0x2b15cd7446cc7199,0x658e000000000000,0x3feba4ac4524363b,0xffefffffffffffff,0x81a5dcf45cee3e71,0x10000000000000,0x7ff8000000000000,0x3ff8000000000000
.quad 0x412b3ab37f812345,0xbf49149cc182207e,0x3f8000003fc00000,0xbe0400004f800000,0xc1d83e4741dc41a5,0xc1c0000041d8d18a,0x40400000c0fd4939,0x42200000bf800000
.quad 0x7fc00000bd91802f,0x3e700000158456ee,0xc0d80000c1a40000,0xbef08e973fa454a2,0xc060f1dc40200000,0x4240000000000001,0xb000000409c0d6b,0xc25e2f45c2a00000
.quad 0x446000007fc00000,0x3e800000807fffff,0x7f7fffff3f65ac02,0x7fffff3f3eacf6,0xcf000000c13e0000,0xc28d104ec2c270ee,0x41b700003fffd410,0x3fa0000080000001
.quad 0x807fffff007fffff,0xee5700003be28bf4,0xf53ac3d900000000,0x807fffffffc12345,0x7c6548f7be05a7be,0x5f0000003f4ce3b8,0xffa0000180000001,0xbec00000be0d96b4
.quad 0xcf000000ff7fffff,0x80000001416c4181,0x3ea000005f000000,0x47c3904b42112f8e,0xbf0e0000c0800000,0x42a8f3253e3cd374,0x3a10000040200000,0xc0ac182d3c6c0000
.quad 0xffc123454b6fd062,0xca4bd6293f800000,0x5f0000007d800000,0x41800000c0228000,0xc034999cf9400000,0x248e00008ce44733,0x3f4000003f000000,0xbfde0000cbb00000
.quad 0xbf0781fd77040000,0xc403c3a5c1600000,0xbdb54ab6bdbec3c5,0x3f000000ff7fffff,0x14bc00000,0x3fa6d21dc207e27c,0xc83234f27adac8f2,0x4f800000387fc000
.quad 0xcbc000003f800000,0x3f5000004166c485,0xbf800000425edf53,0xbd80000033000000,0x48623b82bacc4711,0x41d90820dd8e0000,0x475437a24d57f54e,0x420ce88341780000
.bss
.balign 64
out: .zero 7680
hex: .zero 15360
