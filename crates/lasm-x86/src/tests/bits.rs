use super::*;

fn bit(m: &Machine, slot: usize) -> u64 {
    m.reg64(slot) & 0xFF
}

#[test]
fn lzcnt_counts_leading_zeros() {
    let m = ok(
        "movl $0x00F00000, %eax\nlzcntl %eax, %ebx\nxorl %ecx, %ecx\nlzcntq %rcx, %rdx\n\
                movq $1, %rsi\nlzcntq %rsi, %rsi\nmovq $-1, %rdi\nmovw $0x10, %di\nlzcntw %di, %di\n\
                movl $1, %r8d\nrep bsrl %r8d, %r8d",
    );
    assert_eq!(
        (
            m.reg64(RBX),
            m.reg64(RDX),
            m.reg64(12),
            m.reg64(14),
            m.reg64(16)
        ),
        (8, 64, 63, 0xFFFF_FFFF_FFFF_000B, 31)
    );
}

#[test]
fn lzcnt_and_tzcnt_set_carry_for_zero_and_zero_for_full() {
    let m = ok(
        "xorl %eax, %eax\nlzcntl %eax, %ebx\nsetc %cl\nmovl $-1, %eax\nlzcntl %eax, %ebx\nsetz %dl\n\
                xorl %eax, %eax\ntzcntq %rax, %rbx\nsetc %sil\nmovl $1, %eax\ntzcntl %eax, %ebx\nsetz %dil",
    );
    assert_eq!(
        (bit(&m, RCX), bit(&m, RDX), bit(&m, 12), bit(&m, 14)),
        (1, 1, 1, 1)
    );
}

#[test]
fn bsf_sets_zero_for_a_zero_source() {
    let m =
        ok("xorl %eax, %eax\nbsfl %eax, %ebx\nsetz %cl\nmovl $2, %eax\nbsrl %eax, %ebx\nsetnz %dl");
    assert_eq!((bit(&m, RCX), bit(&m, RDX)), (1, 1));
}

#[test]
fn bt_tests_bits_by_immediate_and_register() {
    let m = ok(
        "movq $0x100000000, %rax\nbtq $32, %rax\nsetc %bl\nmovl $5, %ecx\nbtl %ecx, %eax\nsetc %dl\n\
                movl $3, %ecx\nxorl %esi, %esi\nbtsq %rcx, %rsi\nmovl $67, %ecx\nbtsq %rcx, %rsi\nsetc %dil\n\
                movq $-1, %r8\nmovl $63, %ecx\nbtrq %rcx, %r8\nbtcq %rcx, %r8\nsetnc %r9b",
    );
    assert_eq!(
        (
            bit(&m, RBX),
            bit(&m, RDX),
            m.reg64(12),
            bit(&m, 14),
            m.reg64(16),
            bit(&m, 18)
        ),
        (1, 0, 8, 1, u64::MAX, 1)
    );
}

#[test]
fn bmi1_logic() {
    let m = ok(
        "movq $0xF0, %rax\nmovq $0xFF, %rbx\nandnq %rbx, %rax, %rcx\nmovl $44, %edx\n\
                blsil %edx, %esi\nblsmskl %edx, %edi\nblsrl %edx, %r8d\nmovq $0x10000000000, %r9\n\
                blsrq %r9, %r10\nblsmskq %r9, %r11",
    );
    assert_eq!(
        (
            m.reg64(RCX),
            m.reg64(12),
            m.reg64(14),
            m.reg64(16),
            m.reg64(20),
            m.reg64(22)
        ),
        (0x0F, 4, 7, 40, 0, (1 << 41) - 1)
    );
}

#[test]
fn bmi1_flags() {
    let m = ok(
        "xorl %eax, %eax\nblsrl %eax, %ebx\nsetc %cl\nmovl $8, %eax\nblsil %eax, %ebx\nsetc %dl\n\
                movl $0xF0, %eax\nmovl $0x0F, %ebx\nandnl %eax, %ebx, %esi\nsets %sil\nsetz %dil",
    );
    assert_eq!(
        (bit(&m, RCX), bit(&m, RDX), bit(&m, 12), bit(&m, 14)),
        (1, 1, 0, 0)
    );
}

#[test]
fn bextr_extracts_a_field() {
    let m = ok(
        "movl $0x12345678, %eax\nmovl $0x0804, %ebx\nbextrl %ebx, %eax, %ecx\n\
                movabsq $0xFFFFFFFF12345678, %rdx\nmovl $0x2000, %ebx\nbextrq %rbx, %rdx, %rsi\n\
                movl $0x0840, %ebx\nbextrq %rbx, %rdx, %rdi\nsetz %r8b\nmovl $0x4004, %ebx\nbextrq %rbx, %rdx, %r9",
    );
    assert_eq!(
        (
            m.reg64(RCX),
            m.reg64(12),
            m.reg64(14),
            bit(&m, 16),
            m.reg64(18)
        ),
        (0x67, 0x1234_5678, 0, 1, 0x0FFF_FFFF_F123_4567)
    );
}

#[test]
fn bzhi_clears_high_bits() {
    let m = ok(
        "movq $-1, %rax\nmovl $12, %ebx\nbzhiq %rbx, %rax, %rcx\nsetc %dl\nmovl $70, %ebx\n\
                bzhiq %rbx, %rax, %rsi\nsetc %dil\nmovl $40, %ebx\nbzhil %ebx, %eax, %r8d",
    );
    assert_eq!(
        (
            m.reg64(RCX),
            bit(&m, RDX),
            m.reg64(12),
            bit(&m, 14),
            m.reg64(16)
        ),
        (0xFFF, 0, u64::MAX, 1, 0xFFFF_FFFF)
    );
}

#[test]
fn bmi2_shifts_mask_the_count_and_keep_flags() {
    let m = ok(
        "movq $-8, %rax\nmovl $65, %ebx\nxorl %r11d, %r11d\nshlxq %rbx, %rax, %rcx\n\
                sarxq %rbx, %rax, %rdx\nshrxq %rbx, %rax, %rsi\nmovl $0x80000000, %eax\nmovl $33, %ebx\n\
                shrxl %ebx, %eax, %edi\nsetz %r8b",
    );
    assert_eq!(
        (
            m.reg64(RCX),
            m.reg64(RDX),
            m.reg64(12),
            m.reg64(14),
            bit(&m, 16)
        ),
        (
            (-16i64) as u64,
            (-4i64) as u64,
            0x7FFF_FFFF_FFFF_FFFC,
            0x4000_0000,
            1
        )
    );
}

#[test]
fn rorx_rotates_by_an_immediate() {
    let m = ok(
        "movabsq $0x0123456789ABCDEF, %rax\nrorxq $8, %rax, %rbx\nmovl $0x12345678, %ecx\n\
                rorxl $4, %ecx, %edx",
    );
    assert_eq!(
        (m.reg64(RBX), m.reg64(RDX)),
        (0xEF01_2345_6789_ABCD, 0x8123_4567)
    );
}

#[test]
fn pdep_and_pext_move_bits_through_a_mask() {
    let m = ok(
        "movl $0xB, %eax\nmovl $0xF0F0, %ebx\npdepl %ebx, %eax, %ecx\nmovl $0x12345678, %eax\n\
                movl $0xFF00FF00, %ebx\npextl %ebx, %eax, %edx\nmovq $-1, %rax\n\
                movabsq $0x8000000000000001, %rbx\npdepq %rbx, %rax, %rsi\n\
                movabsq $0x8000000100000000, %rax\npextq %rbx, %rax, %rdi",
    );
    assert_eq!(
        (m.reg64(RCX), m.reg64(RDX), m.reg64(12), m.reg64(14)),
        (0xB0, 0x1256, 0x8000_0000_0000_0001, 2)
    );
}

#[test]
fn shld_and_shrd_shift_in_from_another_register() {
    let m = ok(
        "movq $1, %rax\nmovabsq $0x8000000000000000, %rbx\nshldq $1, %rbx, %rax\n\
                movq $0x10, %r12\nmovq $0xF, %rdx\nshrdq $4, %rdx, %r12\nmovl $0x12345678, %esi\n\
                movl $0xAABBCCDD, %edi\nshldl $8, %edi, %esi\nmovq %rbx, %r8\nmovq $0, %r9\n\
                movl $1, %ecx\nshldq %cl, %r9, %r8\nsetc %r10b\nsetz %r11b",
    );
    assert_eq!(
        (
            m.reg64(RAX),
            m.reg64(24),
            m.reg64(12),
            m.reg64(16),
            bit(&m, 20),
            bit(&m, 22)
        ),
        (3, 0xF000_0000_0000_0001, 0x3456_78AA, 0, 1, 1)
    );
}

#[test]
fn intel_syntax_bit_ops() {
    let m = ok(
        ".intel_syntax noprefix\nmov rax, 0xF0\nmov rbx, 0xFF\nandn rcx, rax, rbx\n\
                mov edx, 0x1234\nmov esi, 0xFF0\npext edi, edx, esi\nlzcnt r8, rcx\n\
                mov r9, -1\nmov r10, 4\nshlx r11, r9, r10\n.att_syntax",
    );
    assert_eq!(
        (m.reg64(RCX), m.reg64(14), m.reg64(16), m.reg64(22)),
        (0x0F, 0x23, 60, (-16i64) as u64)
    );
}

#[test]
fn shrd_without_a_count_uses_cl() {
    let m = ok("movq $0x10, %rax\nmovq $0xF, %rdx\nmovl $4, %ecx\nshrdq %rdx, %rax");
    assert_eq!(m.reg64(RAX), 0xF000_0000_0000_0001);
}

#[test]
fn mulx_multiplies_rdx_without_flags() {
    let m = ok(
        "movq $-1, %rdx\nmovq $3, %rax\nxorl %r11d, %r11d\nmulxq %rax, %rbx, %rcx\nsetz %r8b\n\
                movl $0x80000000, %edx\nmovl $4, %eax\nmulxl %eax, %esi, %edi\nmovq $5, %rdx\n\
                mulxq %rdx, %r9, %r9",
    );
    assert_eq!(
        (
            m.reg64(RBX),
            m.reg64(RCX),
            bit(&m, 16),
            m.reg64(12),
            m.reg64(14),
            m.reg64(18)
        ),
        ((-3i64) as u64, 2, 1, 0, 2, 0)
    );
}

#[test]
fn adcx_and_adox_run_two_carry_chains() {
    let m = ok(
        "movq $-1, %rax\nmovq $1, %rbx\nmovq $-1, %rcx\nmovq $2, %rdx\nxorl %esi, %esi\n\
                adcxq %rbx, %rax\nadoxq %rdx, %rcx\nmovq $0, %r8\nmovq $0, %r9\nadcxq %rsi, %r8\n\
                adoxq %rsi, %r9\nmovl $-1, %r10d\nmovl $-1, %r12d\naddl $1, %r12d\nadcxl %esi, %r10d\nsetc %r11b",
    );
    assert_eq!(
        (
            m.reg64(RAX),
            m.reg64(RCX),
            m.reg64(16),
            m.reg64(18),
            m.reg64(20),
            bit(&m, 22)
        ),
        (0, 1, 1, 1, 0, 1)
    );
}
