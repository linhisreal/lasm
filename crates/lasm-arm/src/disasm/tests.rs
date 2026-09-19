use super::instruction;
use crate::a64::parser::{ItemKind, parse_as};
use crate::common::Isa;

/// Every code in `tests/encodings/*.txt` stands for some instruction with that code.
fn decodes(file: &str, isa: Isa, thumb: bool) {
    let path = format!("{}/tests/encodings/{file}.txt", env!("CARGO_MANIFEST_DIR"));
    let text = std::fs::read_to_string(path).unwrap();
    let mut wrong = Vec::new();
    for line in text.lines() {
        let (code, source) = line.split_once(' ').unwrap();
        let wide = code.len() == 8;
        let number = u32::from_str_radix(code, 16).unwrap();
        let known = instruction(number, isa, thumb, wide, "").is_some();
        if !known {
            wrong.push(format!("{code} {source}"));
        }
    }
    assert!(wrong.is_empty(), "{}:\n{}", wrong.len(), wrong.join("\n"));
}

#[test]
fn a64_codes() {
    decodes("a64", Isa::A64, false);
    decodes("a64_simd", Isa::A64, false);
    decodes("a64_ext", Isa::A64, false);
    decodes("a64_v9", Isa::A64, false);
    decodes("a64_sve", Isa::A64, false);
    decodes("a64_sme2", Isa::A64, false);
}

#[test]
fn a32_codes() {
    decodes("a32", Isa::A32, false);
    decodes("a32_simd", Isa::A32, false);
    decodes("a32_ext", Isa::A32, false);
    decodes("a32_bf16", Isa::A32, false);
    decodes("a32_dsp", Isa::A32, false);
    decodes("a32_v8", Isa::A32, false);
}

#[test]
fn thumb_codes() {
    decodes("thumb", Isa::A32, true);
    decodes("thumb_simd", Isa::A32, true);
    decodes("thumb_ext", Isa::A32, true);
    decodes("thumb_bf16", Isa::A32, true);
    decodes("thumb_dsp", Isa::A32, true);
    decodes("thumb_v8", Isa::A32, true);
}

#[test]
fn it_blocks() {
    // `ite eq`, `moveq`, `addne`, then an `adds` no `it` covers.
    let source = ".thumb\n.inst.n 0xbf0c, 0x2001, 0x1840, 0x1840\n";
    let items = parse_as(source, Isa::A32).unwrap();
    let names: Vec<&str> = (items.iter())
        .filter_map(|i| match &i.kind {
            ItemKind::Instr(i) => Some(i.mnemonic.as_str()),
            _ => None,
        })
        .collect();
    assert_eq!(names, ["ite", "moveq", "addne", "adds"]);
}
