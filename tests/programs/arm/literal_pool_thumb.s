# exit: 0
.syntax unified
.arch armv7-a
.fpu neon-vfpv4
.text
.thumb
.global _start
.type _start, %function
_start:
ldr r4,=s0
ldr r5,=s1
b go
.ltorg
.balign 8
s0:
vldr s1, =0x12345678
vldr d1, =0x9abcdef012345678
vldr s2, =0x3f800000
vldr d3, =0x3ff0000000000000
vldr d4, =0
vldr s4, =0
vldr d5, =0x00ff00ff00ff00ff
vldr d6, =5
vldr d16, =0x0000000500000005
vldr s5, =0xff
vldr s6, =0xc0800000
vldr s7, =0x10203040
vldr s8, =0x12345678
ldr r0, =0x12345678
ldr r0, =0x5
ldr r0,=0x9abcdef0
vldr d7, =0xffffffffffffffff
vldr d8, =0x00000000ff00ff00
vldr d9, =0x0000000012345678
vldr d10, =0x4000000040000000
lab: nop
.ltorg
s1:
.balign 4
go: ldrb r0,[r4],#1
lsr r1,r0,#4
and r0,r0,#15
add r0,r0,#97
add r1,r1,#97
ldr r3,=buf
strb r1,[r3]
strb r0,[r3,#1]
mov r0,#1
ldr r1,=buf
mov r2,#3
mov r7,#4
svc #0
cmp r4,r5
blo go
mov r0,#0
mov r7,#1
svc #0
.data
buf: .ascii "aa\n"
