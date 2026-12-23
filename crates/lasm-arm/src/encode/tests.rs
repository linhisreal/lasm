use super::{At, encode};
use crate::a64::lower::labels::dots;
use crate::a64::parser::{Instruction, ItemKind, parse_as};
use crate::common::Isa;

/// Each line of `tests/encodings/*.txt` is the code GNU `as` gives, then the instruction.
fn matches_gas(file: &str, isa: Isa, thumb: bool) {
    let path = format!("{}/tests/encodings/{file}.txt", env!("CARGO_MANIFEST_DIR"));
    let text = std::fs::read_to_string(path).unwrap();
    let mut wrong = Vec::new();
    let mut count = 0;
    for line in text.lines() {
        let (want, source) = line.split_once(' ').unwrap();
        count += 1;
        let pc = 0x8000;
        let head = if thumb { ".thumb\n" } else { "" };
        let items = dots(parse_as(&format!("{head}{source}\n"), isa).unwrap());
        if thumb {
            let sizes = crate::a32::native::sizes(&items, items.len());
            let size = sizes[items.len() - 1] as usize;
            if size * 2 != want.len() {
                wrong.push(format!("{source}: want {want}, sized {size}"));
                continue;
            }
        }
        let instr: &Instruction = (items.iter())
            .find_map(|i| match &i.kind {
                ItemKind::Instr(i) => Some(i),
                _ => None,
            })
            .unwrap();
        let at = At {
            pc,
            bytes: want.len() as u32 / 2,
            thumb,
            symbol: &|_| Some(pc),
            pool: None,
            old_nop: false,
            switches: false,
            in_it: false,
        };
        let got = encode(instr, isa, &at).map(|bytes| {
            let hex = |b: &[u8]| {
                (b.iter().rev())
                    .map(|b| format!("{b:02x}"))
                    .collect::<String>()
            };
            if thumb {
                bytes.chunks(2).map(hex).collect::<String>()
            } else {
                hex(&bytes)
            }
        });
        if got.as_deref() != Some(want) {
            wrong.push(format!("{source}: want {want}, got {got:?}"));
        }
    }
    assert!(count > 10);
    assert!(
        wrong.is_empty(),
        "{} of {count} wrong:\n{}",
        wrong.len(),
        wrong[..wrong.len().min(80)].join("\n")
    );
}

#[test]
fn a64_codes() {
    matches_gas("a64", Isa::A64, false);
    matches_gas("a64_simd", Isa::A64, false);
    matches_gas("a64_ext", Isa::A64, false);
    matches_gas("a64_v9", Isa::A64, false);
    matches_gas("a64_sve", Isa::A64, false);
    matches_gas("a64_sme2", Isa::A64, false);
}

#[test]
fn a32_codes() {
    matches_gas("a32", Isa::A32, false);
    matches_gas("a32_simd", Isa::A32, false);
    matches_gas("a32_ext", Isa::A32, false);
    matches_gas("a32_dsp", Isa::A32, false);
    matches_gas("a32_v8", Isa::A32, false);
    matches_gas("a32_bf16", Isa::A32, false);
}

#[test]
fn thumb_codes() {
    matches_gas("thumb", Isa::A32, true);
    matches_gas("thumb_simd", Isa::A32, true);
    matches_gas("thumb_ext", Isa::A32, true);
    matches_gas("thumb_dsp", Isa::A32, true);
    matches_gas("thumb_v8", Isa::A32, true);
    matches_gas("thumb_bf16", Isa::A32, true);
}

#[test]
fn it_blocks() {
    // GAS gives these codes, but only with the block's instructions after them.
    let codes = [
        ("it eq", 0xBF08u16),
        ("itt ne", 0xBF1C),
        ("ite gt", 0xBFCC),
        ("ittet lo", 0xBF3B),
        ("itttt ge", 0xBFA1),
        ("iteee hi", 0xBF8F),
    ];
    for (source, want) in codes {
        let items = parse_as(&format!("{source}\n"), Isa::A32).unwrap();
        let ItemKind::Instr(instr) = &items[0].kind else {
            panic!("{source}")
        };
        let at = At {
            pc: 0,
            bytes: 2,
            thumb: true,
            symbol: &|_| None,
            pool: None,
            old_nop: false,
            switches: false,
            in_it: false,
        };
        assert_eq!(
            encode(instr, Isa::A32, &at),
            Some(want.to_le_bytes().to_vec()),
            "{source}"
        );
    }
}

#[test]
fn branches_in_an_it_block() {
    let items = parse_as("beq .Lhere\n", Isa::A32).unwrap();
    let ItemKind::Instr(instr) = &items[0].kind else {
        panic!()
    };
    let code = |in_it| {
        let at = At {
            pc: 0,
            bytes: 2,
            thumb: true,
            symbol: &|_| Some(0),
            pool: None,
            old_nop: false,
            switches: false,
            in_it,
        };
        encode(instr, Isa::A32, &at).unwrap()
    };
    assert_eq!(code(false), 0xD0FEu16.to_le_bytes());
    assert_eq!(code(true), 0xE7FEu16.to_le_bytes());
}
