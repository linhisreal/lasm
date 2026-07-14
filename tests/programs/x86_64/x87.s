    .intel_syntax noprefix
# Each operation runs on every pair of values in two rounding modes; one line is a hash of all
# its results, flags and status words. The expected output is from a real processor.
    .data
    .p2align 4
vals:
    .quad 0x0, 0x0
    .quad 0x8000000000000000, 0x3fff
    .quad 0x8000000000000001, 0x3fff
    .quad 0x8000000000000000, 0x7fff
    .quad 0xc000000000000000, 0x7fff
    .quad 0x8000000000000007, 0x7fff
    .quad 0x1, 0x0
    .quad 0x8000000000000000, 0x0
    .quad 0xffffffffffffffff, 0x7ffe
    .quad 0xc90fdaa22168c235, 0x4000
    .quad 0xa000000000000000, 0xc002
    .quad 0xb504f333f9de6484, 0x3ffe
    .quad 0xffffffffffffffff, 0x403e
    .quad 0x8000000100000001, 0x4020
    .quad 0x5, 0x7fff
    .quad 0xfffe000000000001, 0x400c
    .quad 0xfffffffffffffc00, 0xbc01
    .quad 0xffff800000000000, 0x400e
    .quad 0xebb6a198f1446bea, 0xc009
    .quad 0xf8bfe9bac6a53877, 0x4001
    .quad 0xbc0a74515f2dd97f, 0x3ff6
    .quad 0xf350b51d0d464138, 0x4007
    .quad 0xbc0a74515f2dd97f, 0x3ff6
fvals: .long 0x0, 0x80000000, 0x3f800000, 0xbf800000, 0x7f800000, 0xff800000, 0x7fc00001, 0x7f812345, 0x1, 0x807fffff, 0x800000, 0x7f7fffff, 0x40490fdb, 0x12345678
dvals: .quad 0x0, 0x8000000000000000, 0x3ff0000000000000, 0xbff0000000000000, 0x7ff0000000000000, 0xfff0000000000000, 0x7ff8000000000001, 0x7ff0000000000123, 0x1, 0x800fffffffffffff, 0x10000000000000, 0x7fefffffffffffff, 0x400921fb54442d18, 0x123456789abcdef0
bcd: .byte 0x12, 0x34, 0x56, 0x78, 0x90, 0x12, 0x34, 0x56, 0x78, 0x80
cw: .word 0x37f, 0xa7f, 0x37f
ops:
    .quad op0
    .quad op1
    .quad op2
    .quad op3
    .quad op4
    .quad op5
    .quad op6
    .quad op7
    .quad op8
    .quad op9
    .quad op10
    .quad op11
    .quad op12
    .quad op13
    .quad op14
    .quad op15
    .quad op16
    .quad op17
    .quad op18
    .quad op19
    .quad op20
    .quad op21
    .quad op22
    .quad op23
    .quad op24
    .quad op25
    .quad op26
    .quad op27
    .quad op28
    .quad op29
    .quad op30
    .quad op31
    .quad op32
    .quad op33
    .quad op34
    .quad op35
    .quad op36
    .quad op37
    .quad op38
    .quad op39
    .quad op40
    .quad op41
    .quad op42
    .quad op43
    .quad op44
    .quad op45
    .quad op46
    .quad op47
    .quad op48
    .quad op49
    .quad op50
    .quad op51
    .quad op52
    .quad op53
    .quad op54
    .quad op55
    .quad op56
    .quad op57
    .quad op58
    .quad op59
    .quad op60
    .quad op61
    .quad op62
    .quad op63
    .quad op64
    .quad op65
    .quad op66
    .quad op67
    .quad op68
    .quad op69
    .quad op70
    .quad op71
    .quad op72
    .quad op73
    .quad op74
    .quad op75
    .quad op76
    .quad op77
    .quad op78
    .quad op79
    .quad op80
    .quad op81
    .bss
    .p2align 4
m: .zero 16
r: .zero 32
text: .zero 17
    .text
    .globl _start
_start:
    xor r12d, r12d
next_op:
    xor r15d, r15d
    xor r13d, r13d
next_mode:
    xor ebx, ebx
next_a:
    xor r14d, r14d
next_b:
    fninit
    mov qword ptr m[rip], 0
    mov qword ptr m[rip+8], 0
    lea rdi, vals[rip]
    mov rax, r14
    shl rax, 4
    fld tbyte ptr [rdi+rax]
    mov rax, rbx
    shl rax, 4
    fld tbyte ptr [rdi+rax]
    mov eax, r14d
    xor edx, edx
    mov ecx, 14
    div ecx
    lea r8, fvals[rip]
    lea r8, [r8+4*rdx]
    lea r9, dvals[rip]
    lea r9, [r9+8*rdx]
    lea r10, cw[rip]
    fldcw word ptr [r10+2*r13]
    lea rax, ops[rip]
    mov rax, [rax+8*r12]
    cmp ebx, r14d
    jmp rax
done:
    pushfq
    pop rdx
    and edx, 0x45
    fnstsw ax
    movzx eax, ax
    shl edx, 16
    or eax, edx
    mov dword ptr r[rip+20], eax
    fnclex
    fldcw word ptr cw[rip+4]
    fstp tbyte ptr r[rip]
    fstp tbyte ptr r[rip+10]
    lea rsi, r[rip]
    call mix
    mov rax, [rsi+8]
    call mix_rax
    mov rax, [rsi+16]
    call mix_rax
    lea rsi, m[rip]
    call mix
    mov rax, [rsi+8]
    call mix_rax
    inc r14d
    cmp r14d, 23
    jb next_b
    inc ebx
    cmp ebx, 23
    jb next_a
    inc r13d
    cmp r13d, 2
    jb next_mode
    call show
    inc r12d
    cmp r12d, 82
    jb next_op
    xor edi, edi
    mov eax, 60
    syscall
mix:
    mov rax, [rsi]
mix_rax:
    movabs rcx, 0x9e3779b97f4a7c15
    xor r15, rax
    imul r15, rcx
    rol r15, 29
    ret
show:
    lea rsi, text[rip]
    mov byte ptr [rsi+16], 10
    mov ecx, 16
2:  mov eax, r15d
    and eax, 15
    cmp al, 10
    sbb edx, edx
    and edx, -39
    lea eax, [rax+rdx+87]
    mov byte ptr [rsi+rcx-1], al
    shr r15, 4
    dec ecx
    jnz 2b
    mov edx, 17
    mov edi, 1
    mov eax, 1
    syscall
    ret
op0:
    faddp
    jmp done
op1:
    fmulp
    jmp done
op2:
    fsubp
    jmp done
op3:
    fsubrp
    jmp done
op4:
    fdivp
    jmp done
op5:
    fdivrp
    jmp done
op6:
    fadd st, st(1)
    jmp done
op7:
    fsub st(1), st
    jmp done
op8:
    fscale
    jmp done
op9:
    fprem
    jmp done
op10:
    fprem1
    jmp done
op11:
    fcompp
    jmp done
op12:
    fucompp
    jmp done
op13:
    fcomi st, st(1)
    jmp done
op14:
    fucomip st, st(1)
    jmp done
op15:
    fxch
    jmp done
op16:
    fcmovb st, st(1)
    jmp done
op17:
    fsqrt
    jmp done
op18:
    frndint
    jmp done
op19:
    fchs
    jmp done
op20:
    fabs
    jmp done
op21:
    fxam
    jmp done
op22:
    ftst
    jmp done
op23:
    fxtract
    jmp done
op24:
    fst dword ptr m[rip]
    jmp done
op25:
    fst qword ptr m[rip]
    jmp done
op26:
    fist word ptr m[rip]
    jmp done
op27:
    fist dword ptr m[rip]
    jmp done
op28:
    fistp qword ptr m[rip]
    jmp done
op29:
    fisttp word ptr m[rip]
    jmp done
op30:
    fisttp dword ptr m[rip]
    jmp done
op31:
    fisttp qword ptr m[rip]
    jmp done
op32:
    fbstp tbyte ptr m[rip]
    jmp done
op33:
    fld1
    jmp done
op34:
    fldpi
    jmp done
op35:
    fldl2t
    jmp done
op36:
    fldl2e
    jmp done
op37:
    fldlg2
    jmp done
op38:
    fldln2
    jmp done
op39:
    fld st(0)
    jmp done
op40:
    fxch st(5)
    jmp done
op41:
    fadd st, st(4)
    jmp done
op42:
    fincstp
    jmp done
op43:
    ffree st(0)
    jmp done
op44:
    fadd dword ptr [r8]
    jmp done
op45:
    fmul dword ptr [r8]
    jmp done
op46:
    fsub dword ptr [r8]
    jmp done
op47:
    fsubr dword ptr [r8]
    jmp done
op48:
    fdiv dword ptr [r8]
    jmp done
op49:
    fdivr dword ptr [r8]
    jmp done
op50:
    fcom dword ptr [r8]
    jmp done
op51:
    fcomp dword ptr [r8]
    jmp done
op52:
    fadd qword ptr [r9]
    jmp done
op53:
    fmul qword ptr [r9]
    jmp done
op54:
    fsub qword ptr [r9]
    jmp done
op55:
    fsubr qword ptr [r9]
    jmp done
op56:
    fdiv qword ptr [r9]
    jmp done
op57:
    fdivr qword ptr [r9]
    jmp done
op58:
    fcom qword ptr [r9]
    jmp done
op59:
    fcomp qword ptr [r9]
    jmp done
op60:
    fiadd word ptr [r8]
    jmp done
op61:
    fimul word ptr [r8]
    jmp done
op62:
    fisub word ptr [r8]
    jmp done
op63:
    fisubr word ptr [r8]
    jmp done
op64:
    fidiv word ptr [r8]
    jmp done
op65:
    fidivr word ptr [r8]
    jmp done
op66:
    ficom word ptr [r8]
    jmp done
op67:
    ficomp word ptr [r8]
    jmp done
op68:
    fiadd dword ptr [r8]
    jmp done
op69:
    fimul dword ptr [r8]
    jmp done
op70:
    fisub dword ptr [r8]
    jmp done
op71:
    fisubr dword ptr [r8]
    jmp done
op72:
    fidiv dword ptr [r8]
    jmp done
op73:
    fidivr dword ptr [r8]
    jmp done
op74:
    ficom dword ptr [r8]
    jmp done
op75:
    ficomp dword ptr [r8]
    jmp done
op76:
    fld dword ptr [r8]
    jmp done
op77:
    fld qword ptr [r9]
    jmp done
op78:
    fild word ptr [r8]
    jmp done
op79:
    fild dword ptr [r8]
    jmp done
op80:
    fild qword ptr [r9]
    jmp done
op81:
    fbld tbyte ptr bcd[rip]
    jmp done
