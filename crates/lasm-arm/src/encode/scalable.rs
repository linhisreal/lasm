//! SVE and SME, by the table of forms the runtime decodes with.

use std::collections::HashMap;
use std::sync::LazyLock;

use super::a64::bitmask;
use super::simd::float_immediate;
use crate::a64::parser::{
    Counter, CounterUse, Extend, Form, Gpr, Modifier, Offset, Operand, Preg, SP, Shift, Slice,
    Table, Tile, Use, Vreg, ZR,
};

const LANES: &[u8; 5] = b"bhsdq";

/// A number in the text of a form.
#[derive(Debug)]
pub(crate) struct Hole {
    kind: Kind,
    /// Where each run of bits starts, `None` for zeros, and its length.
    runs: Vec<(Option<u32>, u32)>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
enum Kind {
    Number {
        plus: i64,
        times: i64,
        signed: bool,
        not_31: bool,
    },
    /// One of two floats.
    Either(f64, f64),
    Float,
    /// 8 bits and whether they are 256 times as much.
    Wide {
        signed: bool,
    },
    /// The N, immr and imms of a repeated run of ones.
    Mask,
    Zero,
}

#[derive(Debug)]
enum Piece {
    Text(&'static str),
    Hole(Hole),
    /// The letter of a lane this many sizes above the one in bits 23:22.
    Lane(i32),
}

#[derive(Debug)]
pub(crate) struct Row {
    base: u32,
    sizes: &'static str,
    mask: u32,
    pieces: Vec<Piece>,
}

fn hole(text: &str) -> Hole {
    let either = |a, b| (Kind::Either(a, b), "5.1");
    let (kind, runs) = match text {
        "zero" => (Kind::Zero, ""),
        "half5" => either(0.5, 1.0),
        "half1" => either(0.5, 2.0),
        "one5" => either(0.0, 1.0),
        "float5" => (Kind::Float, "5.8"),
        "wide5" => (Kind::Wide { signed: false }, "5.9"),
        "swide5" => (Kind::Wide { signed: true }, "5.9"),
        "mask5" => (Kind::Mask, "5.13"),
        _ => {
            let (plus, less, rest) = match text.split_once(['+', '-']) {
                Some((plus, rest)) => (plus.parse().unwrap(), text.contains('-'), rest),
                None => (0, false, text),
            };
            let (rest, times) = match rest.split_once('*') {
                Some((rest, times)) => (rest, times.parse().unwrap()),
                None => (rest, 1i64),
            };
            let runs = rest.trim_end_matches(['s', '!']);
            let kind = Kind::Number {
                plus,
                times: if less { -times } else { times },
                signed: rest.ends_with('s'),
                not_31: rest.ends_with('!'),
            };
            (kind, runs)
        }
    };
    let run = |r: &str| {
        if r == "_" {
            return (None, 1);
        }
        let (low, count) = r.split_once('.').unwrap_or((r, "5"));
        (Some(low.parse().unwrap()), count.parse().unwrap())
    };
    let runs = runs.split(',').filter(|r| !r.is_empty()).map(run);
    Hole {
        kind,
        runs: runs.collect(),
    }
}

fn row(line: &'static str) -> Row {
    let (code, rest) = line.split_once(' ').unwrap();
    let (sizes, mut text) = match rest.split_once(' ') {
        Some((sizes, text)) if sizes.bytes().all(|b| b.is_ascii_digit()) => (sizes, text),
        _ => ("", rest),
    };
    let mut pieces = Vec::new();
    let mut free = if sizes.is_empty() { 0 } else { 3 << 22 };
    while let Some(at) = text.find(['<', '.']) {
        if text.as_bytes()[at] == b'<' {
            pieces.push(Piece::Text(&text[..at]));
            let end = text.find('>').unwrap();
            let h = hole(&text[at + 1..end]);
            for (low, count) in &h.runs {
                free |= low.map_or(0, |low| (u32::MAX >> (32 - count)) << low);
            }
            pieces.push(Piece::Hole(h));
            text = &text[end + 1..];
        } else {
            pieces.push(Piece::Text(&text[..=at]));
            text = &text[at + 1..];
            let up = match text.as_bytes().first() {
                Some(b'T') => 0,
                Some(b'N') => -1,
                Some(b'O') => -2,
                Some(b'P') => -3,
                Some(b'W') => 1,
                Some(b'X') => 2,
                _ => continue,
            };
            pieces.push(Piece::Lane(up));
            text = &text[1..];
        }
    }
    pieces.push(Piece::Text(text));
    Row {
        base: u32::from_str_radix(code, 16).unwrap(),
        sizes,
        mask: !free,
        pieces,
    }
}

static ROWS: LazyLock<HashMap<&'static str, Vec<Row>>> = LazyLock::new(|| {
    let table = include_str!("../../../../runtime/src/ScalableForms.luau");
    let (_, table) = table.split_once("[[\n").unwrap();
    let mut rows: HashMap<&str, Vec<Row>> = HashMap::new();
    for line in table.lines().take_while(|l| *l != "]]") {
        let mut words = line.split(' ').skip(1);
        let name = words.find(|w| !w.bytes().all(|b| b.is_ascii_digit()));
        rows.entry(name.unwrap()).or_default().push(row(line));
    }
    rows
});

impl Hole {
    /// The bits of `text`'s first number, and what follows it.
    fn encode<'a>(&self, text: &'a str) -> Option<(u32, &'a str)> {
        let digit = |b: u8| b.is_ascii_digit() || b == b'.' || b == b'-';
        let number = !matches!(self.kind, Kind::Number { .. });
        let end = (text.bytes().enumerate())
            .position(|(i, b)| !(b.is_ascii_digit() || b == b'-' && i == 0 || number && digit(b)));
        let (word, rest) = text.split_at(end.unwrap_or(text.len()));
        let field = match self.kind {
            Kind::Zero => return (word.parse() == Ok(0.0)).then_some((0, rest)),
            Kind::Either(a, b) => {
                let x: f64 = word.parse().ok()?;
                u32::from(x == b).max(if x == a || x == b { 0 } else { return None })
            }
            Kind::Float => float_immediate(word.parse().ok()?)?,
            Kind::Wide { signed } => {
                let x: i64 = word.parse().ok()?;
                let fits = |x: i64| match signed {
                    true => (-128..128).contains(&x),
                    false => (0..256).contains(&x),
                };
                if fits(x) {
                    x as u32 & 255
                } else if x % 256 == 0 && fits(x / 256) {
                    (x / 256) as u32 & 255 | 256
                } else {
                    return None;
                }
            }
            Kind::Mask => bitmask(word.parse::<i64>().ok()? as u64, true)? >> 10,
            Kind::Number {
                plus,
                times,
                signed,
                not_31,
            } => {
                let x = word.parse::<i64>().ok()? - plus;
                let count: u32 = self.runs.iter().map(|r| r.1).sum();
                let (least, end) = match signed {
                    true => (-1i64 << (count - 1), 1 << (count - 1)),
                    false => (0, 1i64 << count),
                };
                let field = x / times;
                if x % times != 0 || !(least..end).contains(&field) || not_31 && field == 31 {
                    return None;
                }
                field as u32
            }
        };
        let (mut at, mut code) = (0, 0);
        for &(low, count) in &self.runs {
            let bits = field >> at & (u32::MAX >> (32 - count));
            match low {
                Some(low) => code |= bits << low,
                None if bits != 0 => return None,
                None => {}
            }
            at += count;
        }
        Some((code, rest))
    }

    /// The number `code` has here, or `None` if it can't be.
    fn decode(&self, code: u32) -> Option<String> {
        let (mut at, mut field) = (0, 0);
        for &(low, count) in &self.runs {
            field |= low.map_or(0, |low| code >> low & (u32::MAX >> (32 - count))) << at;
            at += count;
        }
        let eight = i64::from(field & 255);
        Some(match self.kind {
            Kind::Zero => "0.0".to_string(),
            Kind::Either(a, b) => format!("{:?}", if field == 0 { a } else { b }),
            Kind::Float => {
                let size = f64::from(16 + (field & 15)) / 16.0;
                let power = (field as i32 >> 4 & 7 ^ 4) - 3;
                let sign = if field >> 7 == 1 { -1.0 } else { 1.0 };
                format!("{:?}", sign * size * 2f64.powi(power))
            }
            Kind::Wide { signed } => {
                let eight = if signed && eight > 127 {
                    eight - 256
                } else {
                    eight
                };
                match field >> 8 {
                    1 if eight == 0 => "0, lsl #8".to_string(),
                    times => (eight << (times * 8)).to_string(),
                }
            }
            Kind::Mask => {
                let (n, turn, size) = (field >> 12, field >> 6 & 63, field & 63);
                let bits = 32 - (n << 6 | !size & 63).leading_zeros();
                let bits = 1 << bits.checked_sub(1)?;
                let (ones, turn) = ((size & (bits - 1)) + 1, turn & (bits - 1));
                if ones == bits || bits == 1 {
                    return None;
                }
                let run = u64::MAX >> (64 - ones);
                let all = u64::MAX >> (64 - bits);
                let run = if turn == 0 {
                    run
                } else {
                    (run >> turn | run << (bits - turn)) & all
                };
                let whole = (0..64 / bits).fold(0, |v, k| v | run << (k * bits));
                (whole as i64).to_string()
            }
            Kind::Number {
                plus,
                times,
                signed,
                not_31,
            } => {
                if not_31 && field == 31 {
                    return None;
                }
                let mut x = i64::from(field);
                if signed && field >> (at - 1) == 1 {
                    x -= 1 << at;
                }
                (plus + times * x).to_string()
            }
        })
    }
}

impl Row {
    fn encode(&self, mut text: &str) -> Option<u32> {
        let (mut code, mut set, mut size) = (0, 0, None);
        for piece in &self.pieces {
            match piece {
                Piece::Text(t) => text = text.strip_prefix(t)?,
                Piece::Hole(h) => {
                    let (bits, rest) = h.encode(text)?;
                    let mut mask = 0;
                    for (low, count) in &h.runs {
                        mask |= low.map_or(0, |low| (u32::MAX >> (32 - count)) << low);
                    }
                    if (code ^ bits) & set & mask != 0 {
                        return None;
                    }
                    code |= bits;
                    set |= mask;
                    text = rest;
                }
                Piece::Lane(up) => {
                    let lane = LANES
                        .iter()
                        .position(|l| Some(l) == text.as_bytes().first())?;
                    let this = lane as i32 - up;
                    if size.is_some_and(|s| s != this) {
                        return None;
                    }
                    size = Some(this);
                    text = &text[1..];
                }
            }
        }
        if let Some(size) = size {
            if !self.sizes.contains(char::from_digit(size as u32, 10)?) {
                return None;
            }
            code |= (size as u32) << 22;
        }
        text.is_empty().then_some(self.base | code)
    }

    fn decode(&self, code: u32) -> Option<String> {
        let size = code >> 22 & 3;
        if code & self.mask != self.base
            || !self.sizes.is_empty() && !self.sizes.contains(char::from_digit(size, 10)?)
        {
            return None;
        }
        let mut out = String::new();
        for piece in &self.pieces {
            match piece {
                Piece::Text(t) => out.push_str(t),
                Piece::Hole(h) => out.push_str(&h.decode(code)?),
                Piece::Lane(up) => out.push(LANES[(size as i32 + up) as usize].into()),
            }
        }
        Some(out)
    }
}

/// The text of the form `code` has, in the table's own spelling.
pub(crate) fn decode(code: u32) -> Option<String> {
    let rows = ROWS.values().flatten();
    // The narrowest form is the one that says most.
    let fits = rows.filter_map(|r| Some((r.mask.count_ones(), r.decode(code)?)));
    fits.max().map(|(_, text)| text)
}

/// The number of a pattern such as `vl4`.
fn pattern_code(name: &str) -> Option<u32> {
    let name = name.to_ascii_lowercase();
    PATTERNS
        .iter()
        .find(|p| p.1 == name)
        .map(|p| p.0)
        .or_else(|| name.strip_prefix("vl")?.parse().ok())
}

pub(crate) const PATTERNS: [(u32, &str); 9] = [
    (0, "pow2"),
    (9, "vl16"),
    (10, "vl32"),
    (11, "vl64"),
    (12, "vl128"),
    (13, "vl256"),
    (29, "mul4"),
    (30, "mul3"),
    (31, "all"),
];

/// The number of a prefetch such as `pldl1keep`.
fn prefetch_code(name: &str) -> Option<u32> {
    let name = name.to_ascii_lowercase();
    let (kind, rest) = name.split_at_checked(3)?;
    let kind = [("pld", 0), ("pst", 8)].iter().find(|k| k.0 == kind)?.1;
    let ways = ["l1keep", "l1strm", "l2keep", "l2strm", "l3keep", "l3strm"];
    Some(kind + ways.iter().position(|w| *w == rest)? as u32)
}

/// Whether the number of an operand like `vl4` may stand for it.
fn has_pattern(name: &str) -> bool {
    matches!(name, "ptrue" | "ptrues") || {
        let (stem, lane) = name.split_at(name.len() - 1);
        "bhwd".contains(lane)
            && matches!(
                stem,
                "cnt" | "inc" | "dec" | "sqinc" | "sqdec" | "uqinc" | "uqdec"
            )
    }
}

fn letter(lane: u8) -> char {
    LANES[lane.trailing_zeros() as usize].into()
}

fn gpr(g: &Gpr) -> String {
    let n = if matches!(g.n, SP | ZR) { 31 } else { g.n };
    format!("{}{n}", if g.wide { 'x' } else { 'w' })
}

fn vreg(z: &Vreg) -> String {
    match z.form {
        Form::Lanes(_, lane) => format!("z{}.{}", z.n, letter(lane)),
        Form::Element(lane, i) => format!("z{}.{}[{i}]", z.n, letter(lane)),
        _ => format!("z{}", z.n),
    }
}

fn modifier(m: &Modifier) -> Option<String> {
    let extend = |name: &str, by: u8| match by {
        0 => name.to_string(),
        _ => format!("{name} #{by}"),
    };
    Some(match m {
        Modifier::Shift(Shift::Lsl, by) => format!("lsl #{by}"),
        Modifier::Extend(Extend::Sxtw, by) => extend("sxtw", *by),
        Modifier::Extend(Extend::Uxtw, by) => extend("uxtw", *by),
        Modifier::Mul(n) => format!("mul #{n}"),
        _ => return None,
    })
}

fn offset(offset: &Offset) -> Option<String> {
    let with = |index: String, m: &Option<Modifier>| {
        Some(match m {
            Some(m) => format!(", {index}, {}", modifier(m)?),
            None => format!(", {index}"),
        })
    };
    Some(match offset {
        Offset::Imm(0) | Offset::Vectors(0) => String::new(),
        Offset::Imm(n) => format!(", #{n}"),
        Offset::Vectors(n) => format!(", #{n}, mul vl"),
        Offset::Reg(g, m) => with(gpr(g), m)?,
        Offset::Lanes(z, m) => with(vreg(z), m)?,
        _ => return None,
    })
}

fn tile(t: &Tile) -> String {
    let index = |s: &Slice| {
        let mut text = format!("[{}, {}", gpr(&s.index), s.offset);
        if s.count > 1 {
            text += &format!(":{}", s.offset + s.count - 1);
        }
        if s.groups > 0 {
            text += &format!(", vgx{}", s.groups);
        }
        text + "]"
    };
    match (t.lane, &t.slice) {
        (0, None) => "za".to_string(),
        (0, Some(s)) => format!("za{}", index(s)),
        (lane, None) => format!("za{}.{}", t.n, letter(lane)),
        (lane, Some(s)) if s.of_array() => format!("za.{}{}", letter(lane), index(s)),
        (lane, Some(s)) => {
            let way = if s.vertical { 'v' } else { 'h' };
            format!("za{}{way}.{}{}", t.n, letter(lane), index(s))
        }
    }
}

fn operand(name: &str, o: &Operand) -> Option<String> {
    Some(match o {
        Operand::Reg(g) => gpr(g),
        Operand::Imm(n) if name.starts_with("prf") || has_pattern(name) => format!("~#{n}"),
        Operand::Imm(n) => format!("#{n}"),
        Operand::Float(x) => format!("#{x:?}"),
        Operand::Modifier(m) => modifier(m)?,
        Operand::Sym(s, 0) if name.starts_with("prf") => format!("~#{}", prefetch_code(s)?),
        Operand::Sym(s, 0) if matches!(s.as_str(), "vlx2" | "vlx4") => s.clone(),
        Operand::Sym(s, 0) => format!("~#{}", pattern_code(s)?),
        Operand::Vector(v) => match v.form {
            Form::Scalar(16) => format!("q{}", v.n),
            Form::Scalar(lane) => format!("{}{}", letter(lane), v.n),
            Form::Lanes(count, lane) => format!("v{}.{count}{}", v.n, letter(lane)),
            _ => return None,
        },
        Operand::Scalable(z) => vreg(z),
        Operand::Scalables(all) => {
            let first = vreg(all.first()?);
            let step = |pair: &[Vreg]| (pair[1].n + 32 - pair[0].n) % 32;
            match all.windows(2).next().map(step) {
                None => format!("{{{first}}}"),
                Some(by) if (all.windows(2)).any(|p| step(p) != by || p[0].form != p[1].form) => {
                    return None;
                }
                Some(1) => format!("{{{first}*{}}}", all.len()),
                Some(by) => format!("{{{first}*{}+{by}}}", all.len()),
            }
        }
        Operand::Part(n, i) => format!("z{n}[{i}]"),
        Operand::Predicates([a, b]) => {
            let Use::Lanes(lane) = a.form else {
                return None;
            };
            if a.form != b.form || b.n != (a.n + 1) % 16 {
                return None;
            }
            format!("{{p{}.{}*2}}", a.n, letter(lane))
        }
        Operand::Counter(Counter { n, form }) => match form {
            CounterUse::Whole => format!("pn{n}"),
            CounterUse::Zeroing => format!("pn{n}/z"),
            CounterUse::Lanes(lane) => format!("pn{n}.{}", letter(*lane)),
            CounterUse::Part(i) => format!("pn{n}[{i}]"),
        },
        Operand::Table(Table::Whole) => "zt0".to_string(),
        Operand::Table(Table::Listed) => "{zt0}".to_string(),
        Operand::Table(Table::At(at)) => format!("zt0[{at}]"),
        Operand::Predicate(Preg { n, form }) => match form {
            Use::Whole => format!("p{n}"),
            Use::Merging => format!("p{n}/m"),
            Use::Zeroing => format!("p{n}/z"),
            Use::Lanes(lane) => format!("p{n}.{}", letter(*lane)),
            Use::Flag(lane, g, i) => format!("p{n}.{}[{}, {i}]", letter(*lane), gpr(g)),
        },
        Operand::Mem {
            base, offset: by, ..
        } => format!("[{}{}]", gpr(base), offset(by)?),
        Operand::Scattered(z, by) => format!("[{}{}]", vreg(z), offset(by)?),
        Operand::Tile(t) => tile(t),
        Operand::Tiles(all) if name == "zero" => {
            let mask = all.iter().fold(0, |mask, t| {
                let rows = (0..8).filter(|row| t.lane == 0 || row % t.lane.min(8) == t.n);
                rows.fold(mask, |mask, row| mask | 1 << row)
            });
            format!("{{za#{mask}}}")
        }
        Operand::Tiles(all) => format!("{{{}}}", tile(all.first()?)),
        _ => return None,
    })
}

/// A 64-bit copy of what an immediate repeats in each lane.
fn spread(n: i64, lane: u8) -> i64 {
    if lane == 8 {
        return n;
    }
    let bits = u32::from(lane) * 8;
    let one = n as u64 & (u64::MAX >> (64 - bits));
    (0..64 / bits).fold(0, |v, k| v | one << (k * bits)) as i64
}

/// The name and operands of what `name` stands for, if it is an alias the table leaves out.
fn plain(name: &str, ops: &[Operand]) -> Option<(&'static str, Vec<Operand>)> {
    let predicate = |p: &Preg, form| Operand::Predicate(Preg { n: p.n, form });
    let lanes = |z: &Vreg, lane: u8| {
        let form = Form::Lanes(16 / lane, lane);
        Operand::Scalable(Vreg { n: z.n, form })
    };
    let s = name.ends_with('s');
    Some(match (name, ops) {
        ("mov", [Operand::Scalable(d), Operand::Scalable(n)])
            if matches!(n.form, Form::Lanes(..)) =>
        {
            ("orr", vec![lanes(d, 8), lanes(n, 8), lanes(n, 8)])
        }
        (
            "mov",
            [
                d @ Operand::Scalable(_),
                Operand::Predicate(p),
                n @ Operand::Scalable(_),
            ],
        ) => {
            let p = predicate(p, Use::Whole);
            ("sel", vec![d.clone(), p, n.clone(), d.clone()])
        }
        ("mov" | "movs", [Operand::Predicate(d), Operand::Predicate(n)]) => {
            let (d, n) = (
                predicate(d, d.form),
                [Use::Zeroing, n.form].map(|f| predicate(n, f)),
            );
            let [zeroing, n] = n;
            (
                if s { "orrs" } else { "orr" },
                vec![d, zeroing, n.clone(), n],
            )
        }
        (
            "mov" | "movs",
            [
                d,
                Operand::Predicate(
                    g @ Preg {
                        form: Use::Merging, ..
                    },
                ),
                n @ Operand::Predicate(_),
            ],
        ) => (
            "sel",
            vec![d.clone(), predicate(g, Use::Whole), n.clone(), d.clone()],
        ),
        ("mov" | "movs", [d, g, n @ Operand::Predicate(_)]) => {
            let ops = vec![d.clone(), g.clone(), n.clone(), n.clone()];
            (if s { "ands" } else { "and" }, ops)
        }
        ("not" | "nots", [d @ Operand::Predicate(_), Operand::Predicate(g), n]) => {
            let ops = vec![
                d.clone(),
                predicate(g, Use::Zeroing),
                n.clone(),
                predicate(g, Use::Lanes(1)),
            ];
            (if s { "eors" } else { "eor" }, ops)
        }
        ("fmov", [rest @ .., Operand::Float(x)]) if *x == 0.0 => {
            ("mov", [rest, &[Operand::Imm(0)]].concat())
        }
        ("fmov", [rest @ .., Operand::Imm(0)]) => ("mov", [rest, &[Operand::Imm(0)]].concat()),
        ("mov" | "dup", [d @ Operand::Scalable(_), Operand::Vector(v)]) => {
            let Form::Scalar(lane) = v.form else {
                return None;
            };
            let form = Form::Element(lane, 0);
            (
                "mov",
                vec![d.clone(), Operand::Scalable(Vreg { n: v.n, form })],
            )
        }
        ("mova" | "dup" | "cpy", _) => ("mov", ops.to_vec()),
        ("fdup" | "fcpy", _) => ("fmov", ops.to_vec()),
        (
            "and" | "orr" | "eor" | "bic" | "orn" | "eon" | "dupm" | "mov",
            [Operand::Scalable(d), .., Operand::Imm(n)],
        ) if ops.len() == 3 || matches!(name, "mov" | "dupm") => {
            let Form::Lanes(_, lane) = d.form else {
                return None;
            };
            if ops.len() == 3 && matches!(ops[1], Operand::Predicate(_))
                || lane == 8 && !matches!(name, "bic" | "orn" | "eon" | "mov")
            {
                return None;
            }
            let turned = matches!(name, "bic" | "orn" | "eon");
            let n = Operand::Imm(spread(if turned { !n } else { *n }, lane));
            let name = match name {
                "and" | "bic" => "and",
                "orr" | "orn" => "orr",
                "eor" | "eon" => "eor",
                _ => return Some(("dupm", vec![lanes(d, 8), n])),
            };
            (name, vec![lanes(d, 8), lanes(d, 8), n])
        }
        (_, [d, g, a, b @ Operand::Scalable(_)]) => {
            let turned = match name {
                "cmple" => "cmpge",
                "cmplt" => "cmpgt",
                "cmplo" => "cmphi",
                "cmpls" => "cmphs",
                "fcmle" => "fcmge",
                "fcmlt" => "fcmgt",
                "facle" => "facge",
                "faclt" => "facgt",
                _ => return None,
            };
            (turned, vec![d.clone(), g.clone(), b.clone(), a.clone()])
        }
        _ => return None,
    })
}

/// `za.s[w8, 0]` next to a list with the `vgx2` or `vgx4` it may leave out.
fn grouped(ops: &[Operand]) -> Vec<Operand> {
    let count = ops.iter().find_map(|o| match o {
        Operand::Scalables(all) => Some(all.len() as u8),
        _ => None,
    });
    let mut ops = ops.to_vec();
    for o in &mut ops {
        if let (Some(count), Operand::Tile(Tile { slice: Some(s), .. })) = (count, o)
            && s.of_array()
            && s.groups == 0
        {
            s.groups = count;
        }
    }
    ops
}

fn find(name: &str, ops: &[Operand]) -> Option<u32> {
    let rows = ROWS.get(name)?;
    let ops = grouped(ops);
    let shown: Option<Vec<String>> = ops.iter().map(|o| operand(name, o)).collect();
    let shown = shown?;
    let text = match shown.len() {
        0 => name.to_string(),
        _ => format!("{name} {}", shown.join(", ")),
    };
    // What the source may leave out.
    let mut spellings = vec![text.clone()];
    if let Some(open) = text.strip_suffix(']') {
        let more = [
            ", #0, mul vl",
            ", #0",
            ", x31",
            ", x31, lsl #1",
            ", x31, lsl #2",
            ", x31, lsl #3",
            ", x31, lsl #4",
            ", lsl #0",
            " #0",
        ];
        spellings.extend(more.iter().map(|end| format!("{open}{end}]")));
    }
    spellings.push(format!("{text}, mul #1"));
    spellings.push(format!("{text}, ~#31"));
    spellings.push(format!("{text}, ~#31, mul #1"));
    (spellings.iter()).find_map(|text| rows.iter().find_map(|row| row.encode(text)))
}

/// `mov z0.h, #0xffa0` with its number as the lane reads it, -96.
fn negative(name: &str, ops: &[Operand]) -> Option<Vec<Operand>> {
    let (
        "mov" | "dup" | "cpy",
        [
            Operand::Scalable(Vreg {
                form: Form::Lanes(_, lane @ ..=4),
                ..
            }),
            ..,
            Operand::Imm(n),
        ],
    ) = (name, ops)
    else {
        return None;
    };
    let past = 1i64 << (8 * lane);
    let mut ops = ops.to_vec();
    *ops.last_mut()? = Operand::Imm(n - past);
    (past / 2..past).contains(n).then_some(ops)
}

pub(crate) fn encode(name: &str, ops: &[Operand]) -> Option<u32> {
    if name == "smstart" || name == "smstop" {
        let which = match ops.first() {
            None => 0x0600,
            Some(Operand::Tile(_)) => 0x0400,
            Some(_) => 0x0200,
        };
        return Some(0xD503_407F | which | u32::from(name == "smstart") << 8);
    }
    if let [
        rest @ ..,
        Operand::Imm(n),
        Operand::Modifier(Modifier::Shift(Shift::Lsl, 8)),
    ] = ops
    {
        let shifted = |n| encode(name, &[rest, &[Operand::Imm(n << 8)]].concat());
        // Bit 5 is the immediate's lowest.
        return if *n == 0 {
            Some(shifted(1)? & !(1 << 5))
        } else {
            shifted(*n)
        };
    }
    find(name, ops)
        .or_else(|| {
            let (name, ops) = plain(name, ops)?;
            find(name, &ops).or_else(|| encode(name, &ops))
        })
        .or_else(|| find(name, &negative(name, ops)?))
}
