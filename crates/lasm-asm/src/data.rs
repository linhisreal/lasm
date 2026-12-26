use lasm_ir::{Addr, Diagnostic};

use crate::{Arg, Expr, Item};

// A Luau buffer tops out at 1 GiB, so anything near this could never load anyway.
pub const MAX_SECTION_SIZE: u64 = 0x1000_0000;

// `.balign` always counts bytes and `.p2align` a power of two.
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Align {
    Bytes,
    PowerOfTwo,
}

#[derive(Debug)]
pub struct Dialect {
    pub align: Align,
    pub widths: &'static [(&'static str, usize)],
    pub ignored: &'static [&'static str],
}

impl Dialect {
    pub(crate) fn ignores(&self, name: &str) -> bool {
        self.ignored.contains(&name) || name.starts_with(".cfi_")
    }

    pub fn ignored_in<I>(&self, items: &[Item<I>]) -> usize {
        (items.iter())
            .filter(|item| matches!(&item.kind, crate::ItemKind::Directive { name, .. } if self.ignores(name)))
            .count()
    }

    pub fn is_data(&self, name: &str) -> bool {
        self.width(name).is_some()
            || matches!(
                name,
                ".ascii"
                    | ".asciz"
                    | ".string"
                    | ".string8"
                    | ".string16"
                    | ".string32"
                    | ".space"
                    | ".zero"
                    | ".skip"
                    | ".fill"
                    | ".uleb128"
                    | ".sleb128"
                    | ".float"
                    | ".single"
                    | ".double"
                    | ".float16"
            )
    }

    pub(crate) fn width(&self, name: &str) -> Option<usize> {
        self.widths
            .iter()
            .find(|(n, _)| *n == name)
            .map(|&(_, w)| w)
    }
}

pub fn section_size<I>(item: &Item<I>, size: u64) -> Result<u64, Diagnostic> {
    if size > MAX_SECTION_SIZE {
        return Err(item.error_at(0, format!("section grows past {MAX_SECTION_SIZE:#x} bytes")));
    }
    Ok(size)
}

pub(crate) fn number(arg: &Arg) -> Option<i64> {
    match arg {
        Arg::Expr(Expr {
            sym: None,
            minus: None,
            offset,
            shift,
        }) => Some(offset >> shift),
        _ => None,
    }
}

pub fn count<I>(item: &Item<I>, args: &[Arg], index: usize) -> Result<u64, Diagnostic> {
    match args.get(index).and_then(number) {
        Some(n) if n >= 0 => Ok(n as u64),
        _ => Err(item.error_at(index, "expected a non-negative size")),
    }
}

pub fn align_up(value: u64, to: u64) -> u64 {
    value.div_ceil(to) * to
}

pub fn alignment<I>(
    d: &Dialect,
    item: &Item<I>,
    name: &str,
    args: &[Arg],
) -> Result<Option<u64>, Diagnostic> {
    let powers = match name {
        ".balign" | ".balignw" | ".balignl" => false,
        ".p2align" | ".p2alignw" | ".p2alignl" => true,
        ".align" => d.align == Align::PowerOfTwo,
        _ => return Ok(None),
    };
    let n = count(item, args, 0)?;
    if !powers {
        return Ok(Some(n.max(1)));
    }
    if n > 16 {
        return Err(item.error_at(0, "alignment too large"));
    }
    Ok(Some(1 << n))
}

#[derive(Debug, PartialEq)]
pub struct Common<'a> {
    pub name: &'a str,
    pub align: u64,
    pub start: u64,
    pub end: u64,
}

pub fn is_common(name: &str) -> bool {
    matches!(name, ".comm" | ".lcomm")
}

pub fn common<'a, I>(
    item: &Item<I>,
    name: &str,
    args: &'a [Arg],
    size: u64,
) -> Result<Option<Common<'a>>, Diagnostic> {
    if !is_common(name) {
        return Ok(None);
    }
    let (
        Some(Arg::Expr(Expr {
            sym: Some(symbol),
            minus: None,
            offset: 0,
            shift: 0,
        })),
        2 | 3,
    ) = (args.first(), args.len())
    else {
        return Err(item.error("expected `.comm name, size[, align]`"));
    };
    let length = count(item, args, 1)?;
    let align = match args.get(2) {
        Some(_) => count(item, args, 2)?.max(1),
        None => 1,
    };
    if !align.is_power_of_two() {
        return Err(item.error_at(2, "alignment must be a power of two"));
    }
    let start = section_size(item, align_up(size, align))?;
    Ok(Some(Common {
        name: symbol,
        align,
        start,
        end: section_size(item, start + length)?,
    }))
}

pub fn text_directive<I>(d: &Dialect, item: &Item<I>, name: &str) -> Result<(), Diagnostic> {
    if d.ignores(name) || d.is_data(name) || matches!(name, ".align" | ".balign" | ".p2align") {
        return Ok(());
    }
    Err(item.error(format!("`{name}` is not supported in .text")))
}

pub fn bss_directive<I>(
    d: &Dialect,
    item: &Item<I>,
    name: &str,
    args: &[Arg],
    size: u64,
) -> Result<u64, Diagnostic> {
    if d.ignores(name) {
        return Ok(size);
    }
    if let Some(to) = alignment(d, item, name, args)? {
        return section_size(item, align_up(size, to));
    }
    if matches!(name, ".zero" | ".skip" | ".space") {
        return section_size(item, size + count(item, args, 0)?);
    }
    match d.width(name) {
        Some(width) => {
            if args.iter().any(|arg| number(arg) != Some(0)) {
                return Err(item.error("a .bss value must be zero"));
            }
            section_size(item, size + (width * args.len()) as u64)
        }
        _ => Err(item.error(format!("`{name}` is not supported in .bss"))),
    }
}

pub fn data_directive<I>(
    d: &Dialect,
    item: &Item<I>,
    name: &str,
    args: &[Arg],
    out: &mut Vec<u8>,
    resolve: &dyn Fn(&Expr) -> Result<i64, String>,
) -> Result<(), Diagnostic> {
    if d.ignores(name) {
        return Ok(());
    }
    if let Some(to) = alignment(d, item, name, args)? {
        let size = section_size(item, align_up(out.len() as u64, to))?;
        let most = args.get(2).and_then(number).unwrap_or(i64::MAX);
        if (size as usize - out.len()) as i64 <= most {
            let fill = args.get(1).and_then(number).unwrap_or(0).to_le_bytes();
            let unit = match name.as_bytes().last() {
                Some(b'w') => 2,
                Some(b'l') => 4,
                _ => 1,
            };
            while out.len() < size as usize {
                out.push(fill[out.len() % unit]);
            }
        }
        return Ok(());
    }
    match name {
        ".ascii" | ".asciz" | ".string" | ".string8" | ".string16" | ".string32" => {
            let unit = match name {
                ".string16" => 2,
                ".string32" => 4,
                _ => 1,
            };
            for (index, arg) in args.iter().enumerate() {
                let Arg::Str(bytes) = arg else {
                    return Err(item.error_at(index, "expected a string"));
                };
                let end: &[u8] = if name == ".ascii" { &[] } else { &[0] };
                for byte in bytes.iter().chain(end) {
                    out.push(*byte);
                    out.resize(out.len() + unit - 1, 0);
                }
            }
            return Ok(());
        }
        ".uleb128" | ".sleb128" => {
            for (index, arg) in args.iter().enumerate() {
                let Some(value) = number(arg) else {
                    let Arg::Expr(expr) = arg else {
                        return Err(item.error_at(index, "expected a number"));
                    };
                    let value = resolve(expr).map_err(|m| item.error_at(index, m))?;
                    // Its size has to be known before its value is.
                    for shift in [0, 7, 14, 21, 28] {
                        let more = if shift < 28 { 0x80 } else { 0 };
                        out.push((value >> shift) as u8 & 0x7F | more);
                    }
                    continue;
                };
                leb128(value, name == ".sleb128", out);
            }
            return Ok(());
        }
        ".double" | ".float" | ".single" | ".float16" => {
            for (index, arg) in args.iter().enumerate() {
                let value = match (arg, number(arg)) {
                    (Arg::Float(v), _) => *v,
                    (_, Some(n)) => n as f64,
                    _ => return Err(item.error_at(index, "expected a number")),
                };
                match name {
                    ".double" => out.extend_from_slice(&value.to_le_bytes()),
                    ".float16" => out.extend_from_slice(&half(value).to_le_bytes()),
                    _ => out.extend_from_slice(&(value as f32).to_le_bytes()),
                }
            }
            return Ok(());
        }
        ".zero" | ".skip" | ".space" => {
            let size = section_size(item, out.len() as u64 + count(item, args, 0)?)?;
            let fill = match args.get(1) {
                Some(Arg::Expr(e)) => e.offset as u8,
                _ => 0,
            };
            out.resize(size as usize, fill);
            return Ok(());
        }
        ".fill" => {
            let bytes = fill(item, args)?;
            section_size(item, out.len() as u64 + bytes.len() as u64)?;
            out.extend_from_slice(&bytes);
            return Ok(());
        }
        _ => {}
    }
    let Some(width) = d.width(name) else {
        return Err(item.error(format!("unknown directive `{name}`")));
    };
    for (index, arg) in args.iter().enumerate() {
        let Arg::Expr(expr) = arg else {
            return Err(item.error_at(index, "expected a number or symbol"));
        };
        let value = match number(arg) {
            Some(n) => n,
            None => resolve(expr).map_err(|m| item.error_at(index, m))?,
        };
        if width < 8 {
            let bits = width * 8;
            let (min, max) = (-(1i64 << (bits - 1)), (1i64 << bits) - 1);
            if !(min..=max).contains(&value) {
                return Err(item.error_at(index, format!("{value} does not fit in {name}")));
            }
        }
        let value = match expr {
            Expr {
                sym: Some(_),
                minus: None,
                ..
            } => value as u32 as u64,
            _ => value as u64,
        };
        out.extend_from_slice(&value.to_le_bytes()[..width]);
    }
    Ok(())
}

fn leb128(mut value: i64, signed: bool, out: &mut Vec<u8>) {
    loop {
        let low = value as u8 & 0x7F;
        value = if signed {
            value >> 7
        } else {
            (value as u64 >> 7) as i64
        };
        let last = match signed {
            true => value == if low & 0x40 == 0 { 0 } else { -1 },
            false => value == 0,
        };
        out.push(low | if last { 0 } else { 0x80 });
        if last {
            return;
        }
    }
}

fn fill<I>(item: &Item<I>, args: &[Arg]) -> Result<Vec<u8>, Diagnostic> {
    let times = count(item, args, 0)?;
    let size = match args.len() {
        0 | 1 => 1,
        _ => count(item, args, 1)?.min(8),
    };
    section_size(item, times.saturating_mul(size))?;
    let value = match args.get(2) {
        Some(arg) => number(arg).ok_or_else(|| item.error_at(2, "expected a number"))?,
        None => 0,
    };
    let one = u64::from(value as u32).to_le_bytes();
    Ok(one[..size as usize].repeat(times as usize))
}

fn half(value: f64) -> u16 {
    let sign = (value.is_sign_negative() as u16) << 15;
    let size = value.abs();
    if value.is_nan() {
        return sign | 0x7E00;
    }
    // A step is 2^-24 up to 2^-14, and then a 1024th of the power of two below.
    let exponent = ((size.to_bits() >> 52) as i32 - 1023).clamp(-14, 16);
    let steps = (size / 2f64.powi(exponent - 10)).round_ties_even();
    let bits = steps + 1024.0 * f64::from(exponent + 14);
    sign | (bits as u32).min(0x7C00) as u16
}

pub fn data_labels(symbols: &std::collections::HashMap<String, Addr>) -> Vec<(Addr, String)> {
    let mut out: Vec<(Addr, String)> = (symbols.iter())
        .filter(|&(_, &at)| (lasm_ir::DATA_BASE..lasm_ir::TEXT_BASE).contains(&at))
        .map(|(name, &at)| (at, name.clone()))
        .collect();
    out.sort();
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Expr, ItemKind};

    const X86: Dialect = Dialect {
        align: Align::Bytes,
        widths: &[(".byte", 1), (".word", 2), (".long", 4), (".quad", 8)],
        ignored: &[".globl"],
    };

    const RISCV: Dialect = Dialect {
        align: Align::PowerOfTwo,
        widths: &[
            (".byte", 1),
            (".half", 2),
            (".word", 4),
            (".long", 4),
            (".quad", 8),
        ],
        ignored: &[".globl"],
    };

    fn item() -> Item<()> {
        Item {
            line: 1,
            col: 1,
            kind: ItemKind::Label(String::new()),
            operand_cols: vec![7, 12],
        }
    }

    fn num(offset: i64) -> Arg {
        Arg::Expr(Expr {
            offset,
            ..Expr::default()
        })
    }

    fn data(d: &Dialect, name: &str, args: &[Arg], out: &mut Vec<u8>) -> Result<(), Diagnostic> {
        let symbols = |e: &Expr| {
            let addr = |s: &Option<String>| match s.as_deref() {
                Some("a") => 0x1010,
                Some(_) => 0x1000,
                None => 0,
            };
            Ok(addr(&e.sym) - addr(&e.minus) + e.offset)
        };
        data_directive(d, &item(), name, args, out, &symbols)
    }

    fn bytes(name: &str, args: &[Arg]) -> Vec<u8> {
        let mut out = vec![1];
        data_directive(&X86, &item(), name, args, &mut out, &|_| Ok(0)).unwrap();
        out.split_off(1)
    }

    fn numbers(values: &[i64]) -> Vec<Arg> {
        let number = |&offset: &i64| {
            Arg::Expr(Expr {
                offset,
                ..Expr::default()
            })
        };
        values.iter().map(number).collect()
    }

    #[test]
    fn numbers_of_seven_bits_a_byte() {
        assert_eq!(
            bytes(".uleb128", &numbers(&[300, 127, 128])),
            [0xAC, 2, 127, 0x80, 1]
        );
        assert_eq!(
            bytes(".sleb128", &numbers(&[-300, 63, 64, -64])),
            [0xD4, 0x7D, 63, 0xC0, 0, 0x40]
        );
    }

    #[test]
    fn fills_and_padding() {
        assert_eq!(
            bytes(".fill", &numbers(&[2, 3, 0x1020304])),
            [4, 3, 2, 4, 3, 2]
        );
        assert_eq!(bytes(".fill", &numbers(&[2])), [0, 0]);
        assert_eq!(bytes(".balign", &numbers(&[4, 0xAA])), [0xAA; 3]);
        assert_eq!(bytes(".p2align", &numbers(&[2, 0, 2])), []);
        assert_eq!(
            bytes(".balignw", &numbers(&[4, 0x1234])),
            [0x12, 0x34, 0x12]
        );
        assert_eq!(
            bytes(".string16", &[Arg::Str(b"a".to_vec())]),
            [97, 0, 0, 0]
        );
    }

    #[test]
    fn align_counts_bytes_or_powers_of_two() {
        let mut x86 = vec![0];
        data(&X86, ".align", &[num(3)], &mut x86).unwrap();
        let mut riscv = vec![0];
        data(&RISCV, ".align", &[num(3)], &mut riscv).unwrap();
        assert_eq!((x86.len(), riscv.len()), (3, 8));
        let mut both = vec![0];
        data(&X86, ".p2align", &[num(3)], &mut both).unwrap();
        data(&RISCV, ".balign", &[num(16)], &mut both).unwrap();
        assert_eq!(both.len(), 16);
    }

    #[test]
    fn word_width_follows_the_dialect() {
        let (mut x86, mut riscv) = (Vec::new(), Vec::new());
        data(&X86, ".word", &[num(-2)], &mut x86).unwrap();
        data(&RISCV, ".word", &[num(-2)], &mut riscv).unwrap();
        assert_eq!(x86, [0xfe, 0xff]);
        assert_eq!(riscv, [0xfe, 0xff, 0xff, 0xff]);
    }

    #[test]
    fn a_symbol_difference_works_in_both_dialects() {
        let diff = Arg::Expr(Expr {
            sym: Some("a".into()),
            minus: Some("b".into()),
            offset: 1,
            shift: 0,
        });
        for d in [&X86, &RISCV] {
            let mut out = Vec::new();
            data(d, ".long", std::slice::from_ref(&diff), &mut out).unwrap();
            assert_eq!(out, [0x11, 0, 0, 0]);
        }
    }

    #[test]
    fn a_quad_of_a_symbol_zero_extends_its_address() {
        let sym = Arg::Expr(Expr {
            sym: Some("a".into()),
            minus: None,
            offset: -0x1011,
            shift: 0,
        });
        let mut out = Vec::new();
        data(&RISCV, ".quad", &[sym], &mut out).unwrap();
        assert_eq!(out, [0xff, 0xff, 0xff, 0xff, 0, 0, 0, 0]);
    }

    #[test]
    fn a_value_too_wide_is_reported_at_its_argument() {
        let err = data(&RISCV, ".byte", &[num(1), num(300)], &mut Vec::new()).unwrap_err();
        assert_eq!(
            (err.col, err.message.as_str()),
            (12, "300 does not fit in .byte")
        );
    }

    #[test]
    fn zero_past_the_section_limit_errors() {
        for d in [&X86, &RISCV] {
            let err = data(d, ".zero", &[num(i64::MAX)], &mut vec![0]).unwrap_err();
            assert_eq!(err.message, "section grows past 0x10000000 bytes");
            let err = bss_directive(d, &item(), ".zero", &[num(1)], MAX_SECTION_SIZE).unwrap_err();
            assert_eq!(err.message, "section grows past 0x10000000 bytes");
        }
    }

    #[test]
    fn halves_round_to_nearest() {
        let values = [
            1.5, -2.0, 0.1, 65519.0, 65520.0, 6e-8, 2.98e-8, 6.1e-5, -0.0, 1e300, 2049.0, 2051.0,
        ];
        let mut out = Vec::new();
        data(&RISCV, ".float16", &values.map(Arg::Float), &mut out).unwrap();
        let got: Vec<u16> = (out.chunks(2))
            .map(|b| u16::from_le_bytes([b[0], b[1]]))
            .collect();
        let want = [
            0x3E00, 0xC000, 0x2E66, 0x7BFF, 0x7C00, 0x0001, 0x0000, 0x03FF, 0x8000, 0x7C00, 0x6800,
            0x6802,
        ];
        assert_eq!(got, want);
    }

    #[test]
    fn zero_takes_a_fill_byte() {
        let mut out = Vec::new();
        data(&RISCV, ".zero", &[num(2), num(7)], &mut out).unwrap();
        assert_eq!(out, [7, 7]);
    }

    #[test]
    fn bss_values_must_be_zero() {
        let bss = |d, args: &[Arg]| bss_directive(d, &item(), ".word", args, 4);
        assert_eq!(bss(&RISCV, &[num(0), num(0)]).unwrap(), 12);
        let err = bss(&RISCV, &[num(1)]).unwrap_err();
        assert_eq!(err.message, "a .bss value must be zero");
        assert_eq!(bss(&X86, &[num(0)]).unwrap(), 6);
    }

    #[test]
    fn common_gives_name_size_and_alignment() {
        let sym = Arg::Expr(Expr {
            sym: Some("x".into()),
            ..Expr::default()
        });
        let comm = |args: &[Arg]| {
            let found = common(&item(), ".comm", args, 5)?.unwrap();
            Ok::<_, Diagnostic>((found.name.to_string(), found.align, found.start, found.end))
        };
        assert_eq!(
            comm(&[sym.clone(), num(8), num(4)]).unwrap(),
            ("x".into(), 4, 8, 16)
        );
        assert_eq!(
            comm(&[sym.clone(), num(8)]).unwrap(),
            ("x".into(), 1, 5, 13)
        );
        let err = comm(&[sym.clone(), num(8), num(3)]).unwrap_err();
        assert_eq!(err.message, "alignment must be a power of two");
        let err = comm(&[sym]).unwrap_err();
        assert_eq!(err.message, "expected `.comm name, size[, align]`");
        assert_eq!(common(&item(), ".word", &[], 0).unwrap(), None);
    }

    #[test]
    fn ignored_directives_do_nothing() {
        let mut out = Vec::new();
        data(&X86, ".globl", &[num(1)], &mut out).unwrap();
        text_directive(&X86, &item(), ".globl").unwrap();
        assert!(out.is_empty());
        text_directive(&X86, &item(), ".long").unwrap();
        let err = text_directive(&X86, &item(), ".foo").unwrap_err();
        assert_eq!(err.message, "`.foo` is not supported in .text");
    }
}
