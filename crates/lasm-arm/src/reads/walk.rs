use lasm_asm::ItemKind;

use super::points::{By, Key, Points, Then, sum};
use super::transfer::{self, pieces};
use super::{Place, Root, Step, is_call, is_number, named};
use crate::a64::lower::copy;
use crate::a64::parser::{Form, Offset, Operand, Reloc, SP};
use crate::common::Isa;

impl<'a> Points<'_, 'a> {
    pub(super) fn starts(&mut self, read: usize, at: usize, step: &Step<'a>) {
        for (n, offset) in self.search.addresses(at, step) {
            if n < SP {
                self.go(read, at, Place::Reg(n), offset);
            }
        }
        if step.transfer.as_ref().is_some_and(|t| !t.store) {
            for o in step.ops {
                match o {
                    Operand::Mem {
                        offset: Offset::Reloc(Reloc::Lo12, name, by),
                        ..
                    }
                    | Operand::Sym(name, by) => {
                        self.reach(read, Root::Label(name), Some(*by));
                    }
                    _ => {}
                }
            }
        }
    }

    pub(super) fn callers(&mut self, to: usize, name: &'a str, n: u8, then: Then) {
        let direct = self.search.calls.get(name);
        for &at in direct.map_or(&[][..], Vec::as_slice) {
            self.passed(to, at, n, then);
        }
        if self.search.taken.binary_search(&name).is_ok() {
            self.ask(to, name, n, then);
        }
    }

    // Stores through the same register earlier in the block, and where to ask for the rest.
    pub(super) fn stored_before(&mut self, to: usize, from: usize, n: u8, by: By) -> (usize, By) {
        let search = self.search;
        let mut by = by;
        for at in (0..from).rev() {
            if let ItemKind::Label(_) = search.lines[at].kind {
                return (at + 1, by);
            }
            let Some(step) = &search.steps[at] else {
                continue;
            };
            if step.named & Place::Reg(n).bit() == 0 {
                continue;
            }
            match &step.transfer {
                Some(t) if t.store => {
                    if n != t.base {
                        continue;
                    }
                    if let Some(change) = t.change {
                        by = sum(by, change);
                    }
                    for place in t.at(by.zip(t.offset).map(|(a, b)| a - b)) {
                        self.go(to, at, place, Some(0));
                    }
                }
                Some(t) if n == t.base && t.change.is_none() && !t.gives(n) => {}
                None if compares(step.name) => {}
                _ => return (at + 1, by),
            }
        }
        (0, by)
    }

    pub(super) fn walk(&mut self, to: usize, from: usize, place: Place) {
        let mut want = Some(0);
        let search = self.search;
        for at in (0..from).rev() {
            if let ItemKind::Label(name) = search.lines[at].kind {
                // Whatever comes to a label is worked out once for all that ask.
                if at + 1 != from {
                    self.go(to, at + 1, place, want);
                    return;
                }
                if self.enter(to, at, name, place, want) {
                    return;
                }
                continue;
            }
            let Some(step) = &search.steps[at] else {
                continue;
            };
            if step.named & place.bit() == 0 {
                continue;
            }
            let ends = match place {
                Place::Reg(n) => self.register(to, at, step, n, &mut want),
                Place::Vec(..) => self.vector(to, at, step, place, want),
            };
            if ends && step.always {
                return;
            }
        }
        if place == Place::Reg(SP) {
            self.reach(to, Root::Frame(0), want);
        }
    }

    fn enter(&mut self, to: usize, at: usize, name: &'a str, place: Place, want: By) -> bool {
        let search = self.search;
        let function = search.functions.contains(name);
        if place == Place::Reg(SP) && function {
            self.reach(to, Root::Frame(at), want);
            return true;
        }
        // x8 holds where to put a large result.
        let args = if search.isa == Isa::A64 { 9 } else { 4 };
        if let Place::Reg(n) = place
            && n < args
        {
            self.callers(to, name, n, Then::Add(want));
        }
        let jumps = search.jumps.get(name).map_or(&[][..], Vec::as_slice);
        for &site in jumps {
            self.go(to, site, place, want);
        }
        if search.follows(at) {
            return false;
        }
        let tables = if search.tabled.contains(name) && !function {
            search.computed(at)
        } else {
            Vec::new()
        };
        for &site in &tables {
            self.go(to, site, place, want);
        }
        // Any other label nobody names in a jump may still be reached somehow.
        function || !jumps.is_empty() || !tables.is_empty()
    }

    fn register(&mut self, to: usize, at: usize, step: &Step<'a>, n: u8, want: &mut By) -> bool {
        let search = self.search;
        if is_call(step.name) || matches!(step.name, "svc" | "swi") {
            if n == 0 && !is_call(step.name) {
                self.reach(to, Root::Call(at), *want);
            }
            if n < 2 && is_call(step.name) {
                match step.ops.first() {
                    Some(Operand::Sym(name, 0)) => {
                        self.returned(to, at, search.memory.label_of(name).0, n, *want);
                    }
                    Some(Operand::Reg(_)) => {
                        let from = self.node(Key::Returned(at, n));
                        self.edge(from, to, Then::Add(*want));
                    }
                    _ => {}
                }
            }
            return !(search.kept(n) || n == SP || !is_call(step.name) && n != 0);
        }
        if let Some(t) = &step.transfer {
            if !t.store && t.gives(n) {
                self.loads(to, at, step, Place::Reg(n), *want);
                return true;
            }
            if n != t.base {
                return !t.store && matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
            }
            if let Some(by) = t.change {
                *want = sum(*want, by);
            }
            return false;
        }
        if copy::parse(step.name).is_some() {
            *want = sum(*want, None);
            return false;
        }
        let writes = matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
        if compares(step.name) || !writes {
            return false;
        }
        let plain = step.name.trim_end_matches('s');
        let moves = matches!(
            plain,
            "mov" | "movw" | "adr" | "adrp" | "csel" | "fmov" | "umov" | "vmov"
        );
        let sums = matches!(
            plain,
            "add" | "sub" | "bic" | "and" | "orr" | "movt" | "movk"
        );
        if is_number(step.name) {
            return true;
        }
        // Whatever else is done to an address, it may be undone later.
        let other = !(moves || sums);
        let values = step.ops.iter();
        let values = values.filter(|o| !matches!(o, Operand::Modifier(_)));
        let alone = values.clone().count() == 2 && !moves
            || matches!(plain, "bfi" | "bfxil" | "bfc" | "bfm");
        let by = match (plain, step.ops.last()) {
            _ if other => None,
            ("add", Some(Operand::Imm(n))) => Some(*n),
            ("sub", Some(Operand::Imm(n))) => Some(-*n),
            ("add" | "sub", Some(Operand::Reg(_) | Operand::Modifier(_))) => None,
            _ => Some(0),
        };
        let (unmoved, want) = (*want, sum(*want, by));
        if alone {
            self.go(to, at, Place::Reg(n), want);
        }
        for o in values.skip(1) {
            match (o, named(o)) {
                (Operand::Reg(g), _) if g.n <= SP => {
                    self.go(to, at, Place::Reg(g.n), want);
                }
                (Operand::Vector(_) | Operand::Lane(..), _) => {
                    for place in places(o) {
                        self.go(to, at, place, want);
                    }
                }
                // The low half of an address comes with the high half.
                (Operand::Reloc(reloc, ..), _) if sums && *reloc != Reloc::Hi12 => {}
                (_, Some((name, past))) => {
                    self.reach(to, Root::Label(name), sum(unmoved, Some(past)));
                }
                _ => {}
            }
        }
        true
    }

    fn vector(&mut self, to: usize, at: usize, step: &Step<'a>, place: Place, want: By) -> bool {
        if let Some(t) = &step.transfer {
            let loads = !t.store && t.pieces.iter().any(|p| p.holds(place).is_some());
            if loads {
                self.loads(to, at, step, place, want);
            }
            return loads;
        }
        if is_call(step.name) {
            return true;
        }
        let Some(first) = step.ops.first() else {
            return false;
        };
        let mut written = Vec::new();
        pieces(first, &mut written, &mut 0);
        let Some(past) = written.iter().find_map(|p| p.holds(place)) else {
            // A write to a scalar clears the rest.
            return self.search.isa == Isa::A64
                && matches!(first, Operand::Vector(v) if !matches!(v.form, Form::Element(..)))
                && super::registers(std::slice::from_ref(first)) & place.bit() != 0;
        };
        let moves = matches!(
            step.name,
            "mov" | "fmov" | "vmov" | "dup" | "vdup" | "ins" | "umov"
        );
        let want = sum(want, moves.then_some(0));
        for o in &step.ops[1..] {
            match o {
                Operand::Reg(g) if g.n <= SP => self.go(to, at, Place::Reg(g.n), want),
                _ => {
                    let mut from = Vec::new();
                    pieces(o, &mut from, &mut 0);
                    let whole = matches!(o, Operand::Vector(v) if v.bytes() as i64 > past);
                    for place in transfer::at(&from, (moves && whole).then_some(past)) {
                        self.go(to, at, place, want);
                    }
                }
            }
        }
        true
    }

    fn loads(&mut self, to: usize, at: usize, step: &Step<'a>, place: Place, want: By) {
        let Some(t) = &step.transfer else { return };
        let past = t.pieces.iter().find_map(|p| p.holds(place));
        let address = step.ops.iter().find(|o| {
            matches!(
                o,
                Operand::Mem { .. } | Operand::Sym(..) | Operand::Literal(_)
            )
        });
        match address {
            Some(Operand::Literal(value)) => {
                if let Some((name, by)) = named(value) {
                    self.reach(to, Root::Label(name), sum(want, Some(by)));
                }
            }
            Some(Operand::Sym(name, by)) => {
                let cell = self.cell(Root::Label(name), past.map(|past| by + past));
                self.edge(cell, to, Then::Add(want));
            }
            Some(
                Operand::Reloc(Reloc::Got, name, by)
                | Operand::Mem {
                    offset: Offset::Reloc(Reloc::GotLo12, name, by),
                    ..
                },
            ) => self.reach(to, Root::Label(name), sum(want, Some(*by))),
            Some(Operand::Mem {
                offset: Offset::Reloc(_, name, by),
                ..
            }) => {
                let cell = self.cell(Root::Label(name), past.map(|past| by + past));
                self.edge(cell, to, Then::Add(want));
            }
            _ => {
                let indexed = super::index(step.ops).map(|g| (g, None));
                for (n, offset) in [(t.base, sum(t.offset, past))].into_iter().chain(indexed) {
                    if n > SP {
                        continue;
                    }
                    if want == Some(0) {
                        self.load(to, at, n, offset);
                    } else {
                        let found = self.node(Key::Taken(at, n, offset));
                        self.edge(found, to, Then::Add(want));
                    }
                }
            }
        }
    }
}

fn places(o: &Operand) -> Vec<Place> {
    let mut all = Vec::new();
    pieces(o, &mut all, &mut 0);
    transfer::at(&all, None)
}

fn compares(name: &str) -> bool {
    matches!(
        name,
        "cmp" | "cmn" | "tst" | "teq" | "ccmp" | "ccmn" | "cbz" | "cbnz" | "tbz" | "tbnz"
    )
}
