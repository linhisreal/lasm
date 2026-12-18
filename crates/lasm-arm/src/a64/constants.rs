//! Puts the number in place of each name that `.equ`, `.set` or `=` gives one, as in
//! `len = . - msg`, so an operand can use it wherever it takes a number.

use std::collections::{HashMap, HashSet};
use std::ops::Range;

use lasm_asm::labels::{is_alias, resolve_local_labels};
use lasm_asm::lex::{Tok, Token, lex};

use super::lower::labels::{dots, instruction_symbols};
use super::lower::layout::layout;
use super::parser::{number, parse_tokens};
use crate::a32::native::{arrange, sizes};
use crate::common::Isa;

type Values = HashMap<String, i64>;

struct Line {
    tokens: Vec<Token>,
    /// Where the instruction or directive starts, past the labels.
    start: usize,
    /// The name this line defines.
    name: Option<String>,
}

impl Line {
    fn new(mut tokens: Vec<Token>) -> Line {
        let is_label = |t: &[Token]| {
            matches!(t, [a, b, ..] if b.tok == Tok::Colon
                && matches!(a.tok, Tok::Ident(_) | Tok::Int(_)))
        };
        let mut start = 0;
        while is_label(&tokens[start..]) {
            start += 2;
        }
        if let [name, equals, ..] = &tokens[start..]
            && matches!(name.tok, Tok::Ident(_))
            && equals.tok == Tok::Equals
        {
            let set = Token {
                tok: Tok::Ident(".set".into()),
                ..name.clone()
            };
            let more = matches!(tokens.get(start + 2), Some(t) if t.tok == Tok::Equals);
            tokens.drain(start + 2..start + 2 + usize::from(more));
            tokens[start + 1].tok = Tok::Comma;
            tokens.insert(start, set);
        }
        let name = match &tokens[start..] {
            [directive, name, comma, ..] if comma.tok == Tok::Comma => {
                match (&directive.tok, &name.tok) {
                    (Tok::Ident(d), Tok::Ident(name)) if is_alias(d) => Some(name.clone()),
                    _ => None,
                }
            }
            _ => None,
        };
        Line {
            tokens,
            start,
            name,
        }
    }

    fn body(&self) -> &[Token] {
        &self.tokens[self.start..]
    }

    fn is_instruction(&self) -> bool {
        matches!(&self.body()[0].tok, Tok::Ident(name) if !name.starts_with('.'))
    }

    /// The tokens of the value a definition gives, without the end of the line.
    fn value(&self) -> &[Token] {
        &self.tokens[self.start + 3..self.tokens.len() - 1]
    }

    /// Operands such as `#(end - start)`, which name two labels.
    fn distances(&self) -> Vec<Range<usize>> {
        let mut found = Vec::new();
        if !self.is_instruction() {
            return found;
        }
        for (at, _) in (self.tokens.iter().enumerate()).filter(|(_, t)| t.tok == Tok::Hash) {
            let ends = |t: &Token| matches!(t.tok, Tok::Comma | Tok::RBracket | Tok::End);
            let rest = &self.tokens[at + 1..];
            let len = rest.iter().position(ends).unwrap_or(rest.len());
            if names(&rest[..len]).count() > 1 && rest[0].tok != Tok::Colon {
                found.push(at + 1..at + 1 + len);
            }
        }
        found
    }

    /// Puts in the numbers of the names in `values`.
    fn fill(&mut self, values: &Values) {
        let from = self.start + if self.name.is_some() { 3 } else { 1 };
        for at in from..self.tokens.len() {
            // `:lo12:name` and `name(GOT)` are about an address.
            let relocated = self.tokens[at - 1].tok == Tok::Colon
                || matches!(self.tokens.get(at + 1), Some(t) if t.tok == Tok::LParen);
            if let Tok::Ident(name) = &self.tokens[at].tok
                && !relocated
                && let Some(&value) = values.get(name)
            {
                self.tokens[at].tok = Tok::Int(value);
            }
        }
    }
}

fn names(tokens: &[Token]) -> impl Iterator<Item = &String> {
    tokens.iter().filter_map(|t| match &t.tok {
        Tok::Ident(name) => Some(name),
        _ => None,
    })
}

fn evaluate(tokens: &[Token], values: &Values, isa: Isa) -> Option<i64> {
    let filled = tokens.iter().map(|t| {
        let tok = match &t.tok {
            Tok::Ident(name) => Tok::Int(*values.get(name)?),
            tok => tok.clone(),
        };
        Some(Token { tok, ..*t })
    });
    number(filled.collect::<Option<Vec<_>>>()?, isa)
}

/// Goes through the definitions in order, telling `visit` which numbers hold at each line.
fn walk(lines: &mut [Line], values: &Values, isa: Isa, visit: &mut dyn FnMut(&mut Line, &Values)) {
    let mut now = values.clone();
    for line in lines {
        if let Some(name) = &line.name
            && let Some(value) = evaluate(line.value(), &now, isa)
        {
            now.insert(name.clone(), value);
        }
        visit(line, &now);
    }
}

/// The tokens with the numbers in place, and whether one holds only with the code laid out as an
/// assembler would.
pub(crate) fn resolve(tokens: Vec<Token>, isa: Isa) -> (Vec<Token>, bool) {
    let mut lines: Vec<Line> = (tokens.split_inclusive(|t| t.tok == Tok::End))
        .map(|line| Line::new(line.to_vec()))
        .collect();
    let mut defined: HashMap<String, usize> = HashMap::new();
    for name in lines.iter().filter_map(|l| l.name.clone()) {
        *defined.entry(name).or_default() += 1;
    }
    if defined.is_empty() && lines.iter().all(|l| l.distances().is_empty()) {
        return (tokens, false);
    }
    let mut values = Values::new();
    let mut measured = false;
    let mut sized = false;
    loop {
        let mut found = values.clone();
        let mut seen = HashSet::new();
        walk(&mut lines, &values, isa, &mut |line, now| {
            // A use before the first definition gets what that one gives.
            if let Some(name) = &line.name
                && seen.insert(name.clone())
                && let Some(&value) = now.get(name)
            {
                found.insert(name.clone(), value);
            }
        });
        if found.len() == values.len() {
            if measured || !needs_layout(&lines, &values) {
                break;
            }
            measured = true;
            sized = measure(&mut lines, &mut found, isa);
        }
        values = found;
    }
    walk(&mut lines, &values, isa, &mut |line, now| {
        line.fill(now);
        let Some(name) = line.name.clone() else {
            return;
        };
        let count = defined.entry(name.clone()).or_default();
        *count -= 1;
        // Only the last value stays for the symbol table.
        if now.contains_key(&name) {
            let from = if *count > 0 {
                line.start
            } else {
                line.start + 3
            };
            let end = line.tokens.len() - 1;
            let value = Tok::Int(now[&name]);
            let value = (*count == 0).then(|| Token {
                tok: value,
                ..line.tokens[from].clone()
            });
            line.tokens.splice(from..end, value);
        }
    });
    (lines.into_iter().flat_map(|l| l.tokens).collect(), sized)
}

/// Whether an instruction or a size uses a number that depends on where labels are.
fn needs_layout(lines: &[Line], values: &Values) -> bool {
    let open: HashSet<&String> = (lines.iter())
        .filter(|l| l.name.as_ref().is_some_and(|n| !values.contains_key(n)))
        .filter(|l| {
            let mut unknown = names(l.value()).filter(|n| !values.contains_key(*n));
            unknown.next().is_some() && unknown.next().is_some()
        })
        .filter_map(|l| l.name.as_ref())
        .collect();
    lines.iter().any(|line| {
        let takes_number = line.is_instruction()
            || matches!(&line.body()[0].tok, Tok::Ident(n)
                if matches!(n.as_str(), ".skip" | ".space" | ".zero"));
        !line.distances().is_empty()
            || (takes_number || line.name.is_some())
                && line.body().windows(2).any(|pair| {
                    !matches!(pair[0].tok, Tok::Equals | Tok::Colon)
                        && matches!(&pair[1].tok, Tok::Ident(n) if open.contains(n))
                        && line.name.as_ref() != names(&pair[1..]).next()
                })
    })
}

/// Adds the numbers that count from labels, by laying the program out without its code. Gives
/// whether one of them needed the code.
fn measure(lines: &mut [Line], values: &mut Values, isa: Isa) -> bool {
    let at = |name: String, like: &Token| {
        [Tok::Ident(name), Tok::Colon].map(|tok| Token {
            tok,
            ..like.clone()
        })
    };
    // A label for each `.` and `1:`, which mean something else on another line.
    let mut locals: HashMap<i64, String> = HashMap::new();
    let mut marks: Vec<Vec<Token>> = Vec::new();
    for (k, line) in lines.iter_mut().enumerate() {
        let mut mark = Vec::new();
        let head = line.tokens[..line.start].iter();
        for number in head.filter_map(|t| match t.tok {
            Tok::Int(n) => Some(n),
            _ => None,
        }) {
            let name = format!(".#{k}:{number}");
            mark.extend(at(name.clone(), &line.tokens[0]));
            locals.insert(number, name);
        }
        let mut ranges = line.distances();
        if line.name.is_some() {
            ranges.push(line.start + 3..line.tokens.len() - 1);
        }
        for i in ranges.into_iter().flatten() {
            let Tok::Ident(name) = &mut line.tokens[i].tok else {
                continue;
            };
            let local = name.strip_suffix('b').and_then(|n| n.parse().ok());
            if name == "." {
                *name = format!(".#{k}");
                mark.extend(at(name.clone(), &line.tokens[0]));
            } else if let Some(label) = local.and_then(|n: i64| locals.get(&n)) {
                name.clone_from(label);
            }
        }
        marks.push(mark);
    }
    // What is the same in two layouts with every section and Thumb instruction moved is a number.
    let addresses = [("", 0), (".w", 4096)].map(|(wide, moved)| {
        let filled = |line: &Line| {
            // A load of a literal adds it to the next pool.
            if line.is_instruction() && !line.body().iter().any(|t| t.tok == Tok::Equals) {
                return vec![word(Tok::Ident(format!("nop{wide}")))];
            }
            let mut line = Line::new(line.tokens.clone());
            line.fill(values);
            let mut body = line.body()[..line.body().len() - 1].to_vec();
            if line.is_instruction()
                && isa == Isa::A32
                && let Tok::Ident(name) = &mut body[0].tok
                && name.starts_with("ldr")
                && !name.contains('.')
            {
                name.push_str(wide);
            }
            body
        };
        addresses(lines, &marks, &filled, moved, isa)
    });
    let [Some(one), Some(two)] = addresses else {
        return false;
    };
    let same = |tokens: &[Token], more: &[Values; 2]| {
        let a = evaluate(tokens, &more[0], isa)?;
        (evaluate(tokens, &more[1], isa)? == a).then_some(a)
    };
    let mut known = [one, two];
    for all in &mut known {
        all.extend(values.iter().map(|(n, v)| (n.clone(), *v)));
    }
    loop {
        let before = values.len();
        for line in lines.iter() {
            if let Some(name) = &line.name
                && !values.contains_key(name)
                && let Some(value) = same(line.value(), &known)
            {
                values.insert(name.clone(), value);
                for all in &mut known {
                    all.insert(name.clone(), value);
                }
            }
        }
        if values.len() == before {
            break;
        }
    }
    for line in lines.iter_mut() {
        for range in line.distances().into_iter().rev() {
            if let Some(value) = same(&line.tokens[range.clone()], &known) {
                let token = Token {
                    tok: Tok::Int(value),
                    ..line.tokens[range.start].clone()
                };
                line.tokens.splice(range, [token]);
            }
        }
    }
    let [first, _] = known;
    let Some(sized) = sized(lines, &marks, values, first, isa) else {
        return false;
    };
    for line in lines.iter_mut() {
        measure_in(line, values, &sized, isa);
    }
    true
}

/// Puts a number in place of each distance and unknown name an instruction has after a `#`.
fn measure_in(line: &mut Line, values: &Values, addresses: &Values, isa: Isa) {
    let mut ranges = line.distances();
    if line.is_instruction() {
        let single = |at: &usize| {
            line.tokens[at - 1].tok == Tok::Hash
                && matches!(&line.tokens[*at].tok, Tok::Ident(n) if !values.contains_key(n))
                && matches!(
                    line.tokens[at + 1].tok,
                    Tok::Comma | Tok::RBracket | Tok::End
                )
        };
        ranges.extend(
            (1..line.tokens.len() - 1)
                .filter(single)
                .map(|at| at..at + 1),
        );
    }
    ranges.sort_unstable_by_key(|r| r.start);
    for range in ranges.into_iter().rev() {
        if let Some(value) = evaluate(&line.tokens[range.clone()], addresses, isa) {
            let token = Token {
                tok: Tok::Int(value),
                ..line.tokens[range.start].clone()
            };
            line.tokens.splice(range, [token]);
        }
    }
}

/// Where the labels are with every instruction as long as an assembler makes it, for distances
/// over Thumb code. The lengths may depend on the distances, so this goes on until they agree.
fn sized(
    lines: &[Line],
    marks: &[Vec<Token>],
    values: &Values,
    mut known: Values,
    isa: Isa,
) -> Option<Values> {
    let open = |line: &Line| {
        let mut filled = Line::new(line.tokens.clone());
        measure_in(&mut filled, values, &known, isa);
        filled.tokens.len() != line.tokens.len()
            || (filled.tokens.iter().zip(&line.tokens)).any(|(a, b)| a.tok != b.tok)
    };
    if isa == Isa::A64 || !lines.iter().any(open) {
        return None;
    }
    for _ in 0..8 {
        let filled = |line: &Line| {
            let mut line = Line::new(line.tokens.clone());
            measure_in(&mut line, values, &known, isa);
            line.fill(values);
            line.body()[..line.body().len() - 1].to_vec()
        };
        let mut next = addresses(lines, marks, &filled, 0, isa)?;
        next.extend(values.iter().map(|(n, v)| (n.clone(), *v)));
        for line in lines {
            if let Some(name) = &line.name
                && !values.contains_key(name)
                && let Some(value) = evaluate(line.value(), &next, isa)
            {
                next.insert(name.clone(), value);
            }
        }
        if next == known {
            return Some(known);
        }
        known = next;
    }
    None
}

fn word(tok: Tok) -> Token {
    Token {
        tok,
        line: 0,
        col: 0,
    }
}

/// Where the labels are with the code `filled` gives and the sections `moved` further on.
fn addresses(
    lines: &[Line],
    marks: &[Vec<Token>],
    filled: &dyn Fn(&Line) -> Vec<Token>,
    moved: i64,
    isa: Isa,
) -> Option<Values> {
    let gap = |bytes| {
        let words = [".data", "", ".skip"].map(|w| match w {
            "" => word(Tok::End),
            w => word(Tok::Ident(w.into())),
        });
        let end = [word(Tok::Int(bytes)), word(Tok::End)];
        words.into_iter().chain(end)
    };
    let mut tokens: Vec<Token> = gap(moved).collect();
    tokens.extend([word(Tok::Ident(".text".into())), word(Tok::End)]);
    for (line, mark) in lines.iter().zip(marks) {
        tokens.extend(mark.iter().cloned());
        tokens.extend(line.tokens[..line.start].iter().cloned());
        let end = line.tokens.last()?.clone();
        if line.name.is_none() && line.body().len() > 1 {
            tokens.extend(filled(line));
        }
        tokens.push(end);
    }
    tokens.extend(gap(2 * moved));
    let items = dots(parse_tokens(&tokens, isa).ok()?);
    let items = arrange(resolve_local_labels(items, instruction_symbols).ok()?, isa);
    let sizes = sizes(&items, items.len());
    let (layout, problems) = layout(&items, isa, Some(&sizes));
    let symbols = layout.symbols.into_iter();
    (problems.is_empty()).then(|| symbols.map(|(name, at)| (name, at.into())).collect())
}

/// Where the labels are with the lengths an assembler gives instructions.
pub(crate) fn label_addresses(text: &str, isa: Isa) -> Option<HashMap<String, u32>> {
    let (tokens, _) = resolve(lex(text, super::parser::dialect(isa)).ok()?, isa);
    let items = dots(parse_tokens(&tokens, isa).ok()?);
    let items = arrange(resolve_local_labels(items, instruction_symbols).ok()?, isa);
    let sizes = sizes(&items, items.len());
    Some(layout(&items, isa, Some(&sizes)).0.symbols)
}
