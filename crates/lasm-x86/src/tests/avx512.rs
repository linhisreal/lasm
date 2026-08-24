use super::*;

const K: usize = 260;
const ZMM_TOP: usize = 420;

fn zmm(m: &Machine, n: usize) -> Vec<u32> {
    let mut words = ymm(m, n).to_vec();
    words.extend_from_slice(&m.r[ZMM_TOP + 8 * n..ZMM_TOP + 8 * n + 8]);
    words
}

const COUNT: &str = ".data\n.balign 64\nv: .long 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16\n.text\n";

fn load(body: &str) -> String {
    format!("vmovdqu32 v(%rip), %zmm1\nmovl $0x8005, %eax\nkmovw %eax, %k1\n{body}\n")
}

#[test]
fn a_mask_picks_the_lanes_that_change() {
    let m = ok_with(
        COUNT,
        &load(
            "vmovdqa32 %zmm1, %zmm2\nvpaddd %zmm1, %zmm1, %zmm2{%k1}\nvpaddd %zmm1, %zmm1, %zmm3{%k1}{z}",
        ),
    );
    let want = |other: fn(u32) -> u32| -> Vec<u32> {
        (0..16)
            .map(|i| {
                if 0x8005 >> i & 1 == 1 {
                    2 * (i + 1)
                } else {
                    other(i + 1)
                }
            })
            .collect()
    };
    assert_eq!(zmm(&m, 2), want(|x| x));
    assert_eq!(zmm(&m, 3), want(|_| 0));
}

#[test]
fn both_syntaxes_say_the_same() {
    for (att, intel) in [
        (
            "vaddps {rz-sae}, %zmm1, %zmm2, %zmm3{%k1}{z}",
            "vaddps zmm3{k1}{z}, zmm2, zmm1, {rz-sae}",
        ),
        (
            "vaddps (%rdi){1to16}, %zmm2, %zmm3",
            "vaddps zmm3, zmm2, dword ptr [rdi]{1to16}",
        ),
        (
            "vaddps (%rdi){1to16}, %zmm2, %zmm3",
            "vaddps zmm3, zmm2, DWORD BCST [rdi]",
        ),
        (
            "vcmpltpd {sae}, %zmm1, %zmm2, %k2{%k3}",
            "vcmpltpd k2{k3}, zmm2, zmm1, {sae}",
        ),
        (
            "vpgatherdd (%rsi,%zmm18,4), %zmm19{%k1}",
            "vpgatherdd zmm19{k1}, [rsi+zmm18*4]",
        ),
    ] {
        let ops = |src: &str| -> Vec<Op> {
            let program = compile(src).unwrap_or_else(|e| panic!("{src}: {e}"));
            let ops = program.blocks.iter().flat_map(|b| &b.ops);
            ops.filter(|op| !matches!(op, Op::Source(_)))
                .cloned()
                .collect()
        };
        assert_eq!(
            ops(&format!("main:\n{att}\nret\n")),
            ops(&format!(".intel_syntax noprefix\nmain:\n{intel}\nret\n")),
            "{att}"
        );
    }
}

#[test]
fn mask_registers_have_64_bits() {
    let m = ok(
        "movabsq $0x8000000180000001, %rax\nkmovq %rax, %k1\nkshiftrq $31, %k1, %k2\n\
        kshiftlq $1, %k1, %k3\nknotd %k1, %k4\nkunpckdq %k1, %k2, %k5\nkaddb %k1, %k1, %k6",
    );
    let k = |n: usize| m.reg64(K + 2 * n);
    assert_eq!(k(1), 0x8000_0001_8000_0001);
    assert_eq!(k(2), 0x1_0000_0003);
    assert_eq!(k(3), 0x3_0000_0002);
    assert_eq!(k(4), 0x7FFF_FFFE);
    assert_eq!(k(5), 0x0000_0003_8000_0001);
    assert_eq!(k(6), 2);
}

#[test]
fn an_avx_write_clears_the_top_of_a_zmm() {
    let m = ok_with(
        COUNT,
        &load("vmovdqa64 %zmm1, %zmm2\nvpaddd %ymm1, %ymm1, %ymm1\nvmovd %eax, %xmm2"),
    );
    assert_eq!(zmm(&m, 1)[7..10], [16, 0, 0]);
    assert_eq!(zmm(&m, 2)[..5], [0x8005, 0, 0, 0, 0]);
    assert_eq!(zmm(&m, 2)[8..], [0; 8]);
}

#[test]
fn ternary_logic_follows_its_table() {
    for imm in 0..=255u32 {
        let m = ok(&format!(
            "movl $0xF0, %eax\nvmovd %eax, %xmm1\nmovl $0xCC, %eax\nvmovd %eax, %xmm2\n\
             movl $0xAA, %eax\nvmovd %eax, %xmm3\nvpternlogd ${imm}, %xmm3, %xmm2, %xmm1"
        ));
        assert_eq!(xmm(&m, 1)[0] & 0xFF, imm);
    }
}

#[test]
fn only_programs_that_need_them_get_the_slots() {
    let slots = |src: &str| {
        let program = compile(&format!("main:\n{src}\nret\n")).unwrap();
        (program.slots.len(), program.vector)
    };
    assert_eq!(slots("vpaddd %ymm1, %ymm2, %ymm3"), (260, None));
    assert_eq!(slots("vpaddd %ymm1, %ymm2, %ymm16"), (1024, Some(64)));
    assert_eq!(slots("kmovw %eax, %k1"), (1024, Some(64)));
}

#[test]
fn avx512_errors() {
    for (src, needle) in [
        ("vpaddd %zmm1, %zmm2, %zmm3{%k0}", "`k0` can't be a mask"),
        ("vpsadbw %zmm1, %zmm2, %zmm3{%k1}", "takes no mask"),
        ("phaddd %zmm1, %zmm2", "phaddd"),
        ("vpaddw (%rax){1to32}, %zmm2, %zmm3", "can't repeat"),
        ("vexp2pd %ymm1, %ymm2", "only takes zmm"),
        ("vexp2ss %xmm1, %xmm2, %xmm3", "vexp2ss"),
        ("v4fmaddps (%rax), %ymm4, %ymm1", "a zmm register"),
        ("v4fmaddps %zmm3, %zmm4, %zmm1", "and memory"),
        (
            "vp4dpwssd (%rax){1to16}, %zmm4, %zmm1",
            "takes no broadcast",
        ),
        ("vgatherpf0dps (%rax,%zmm1,4)", "needs a mask"),
        ("vgatherpf0dpd (%rax,%zmm1,8){%k1}", "a ymm index"),
        ("vpaddd %zmm1, %ymm2, %ymm3", "zmm register"),
        ("vextracti32x4 $1, %zmm1, %ymm2", "xmm register"),
        ("vaddps {rz-sae}, %ymm1, %ymm2, %ymm3", "rounding"),
        ("vaddps (%rax){1to8}, %zmm2, %zmm3", "{1to16}"),
        ("vpaddd %zmm1, %zmm2, %zmm3{z}", "needs a mask"),
        (
            "vpgatherqd (%rsi,%zmm18,4), %zmm19{%k1}",
            "different numbers",
        ),
        ("vpgatherdd (%rsi,%zmm18,4), %zmm19", "needs a mask"),
        ("vpcmpeqd %zmm1, %zmm2, %zmm3", "mask register"),
        ("kaddb %rax, %k1, %k2", "mask register"),
        ("vpaddd %ymm1, %xmm2, %xmm3", "must be a"),
        ("vmovaps (%xmm1), %xmm2", "general register"),
    ] {
        let message = error(&format!("main:\n{src}\nret\n"));
        assert!(message.contains(needle), "{src}: {message}");
    }
}

#[test]
fn cpuid_lists_what_runs() {
    let leaf = |sub: u32| {
        let m = ok(&format!("movl $7, %eax\nmovl ${sub}, %ecx\ncpuid"));
        [m.r[RAX], m.r[RBX], m.r[RCX], m.r[RDX]]
    };
    let [subs, ebx, ecx, edx] = leaf(0);
    assert_eq!(subs, 1);
    for bit in [16, 17, 21, 28, 30, 31] {
        assert_eq!(ebx >> bit & 1, 1);
    }
    for bit in [1, 6, 11, 12, 14] {
        assert_eq!(ecx >> bit & 1, 1);
    }
    assert_eq!((edx >> 8 & 1, edx >> 23 & 1), (1, 1));
    assert_eq!(leaf(1), [0x8000_0030, 0, 0, 0]);
    assert_eq!(leaf(2), [0; 4]);
}
