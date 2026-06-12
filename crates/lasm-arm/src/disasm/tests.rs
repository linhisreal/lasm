use super::instruction;
use crate::common::Isa;

/// Every code in `tests/encodings/*.txt` stands for some instruction with that code.
fn decodes(file: &str, isa: Isa, thumb: bool, unknown: &[&str]) {
    let path = format!("{}/tests/encodings/{file}.txt", env!("CARGO_MANIFEST_DIR"));
    let text = std::fs::read_to_string(path).unwrap();
    let mut wrong = Vec::new();
    for line in text.lines() {
        let (code, source) = line.split_once(' ').unwrap();
        let wide = code.len() == 8;
        let number = u32::from_str_radix(code, 16).unwrap();
        let known = instruction(number, isa, thumb, wide).is_some();
        if known == unknown.iter().any(|name| source.starts_with(name)) {
            wrong.push(format!("{code} {source}"));
        }
    }
    assert!(wrong.is_empty(), "{}:\n{}", wrong.len(), wrong.join("\n"));
}

#[test]
fn a64_codes() {
    decodes("a64", Isa::A64, false, &["adrp"]);
}

#[test]
fn a32_codes() {
    decodes("a32", Isa::A32, false, &["v"]);
}

#[test]
fn thumb_codes() {
    decodes("thumb", Isa::A32, true, &["v"]);
}
