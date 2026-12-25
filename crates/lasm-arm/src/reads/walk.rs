use lasm_asm::ItemKind;

use super::points::{Key, Points, Then, Want, sum};
use super::transfer::{self, pieces};
use super::{Place, Root, Step, is_call, is_number, leaves, named};
use crate::a64::lower::copy;
use crate::a64::parser::{Form, Offset, Operand, Reloc, SP};
use crate::common::Isa;

impl<'a> Points<'_, 'a> {
    pub(super) fn starts(&mut self, read: usize, at: usize, step: &Step<'a>) {
        for (n, offset) in self.search.addresses(at, step) {
            if n < SP {
                self.go(read, at, Place::Reg(n), Want::Value(offset));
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
                        self.reach(read, Root::Label(name), Want::Value(Some(*by)));
                    }
                    _ => {}
                }
            }
        }
    }

    pub(super) fn callers(&mut self, to: usize, name: &str, n: u8, want: Want) {
        let direct = self.search.calls.get(name);
        for &at in direct.map_or(&[][..], Vec::as_slice) {
            self.go(to, at, Place::Reg(n), want);
        }
        if self.search.taken.binary_search(&name).is_ok() {
            let from = self.node(Key::Passed(n, want.offset()));
            self.anywhere(from, to, want);
        }
    }

    fn anywhere(&mut self, from: usize, to: usize, want: Want) {
        let by = match want {
            Want::Value(by) => by,
            Want::Memory(_) => Some(0),
        };
        self.edge(from, to, Then::Add(by));
    }

    pub(super) fn walk(&mut self, to: usize, from: usize, place: Place, mut want: Want) {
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

    fn enter(&mut self, to: usize, at: usize, name: &str, place: Place, want: Want) -> bool {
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
            self.callers(to, name, n, want);
        }
        let jumps = search.jumps.get(name).map_or(&[][..], Vec::as_slice);
        for &site in jumps {
            self.go(to, site, place, want);
        }
        let mut above = (0..at).rev().filter_map(|k| search.steps[k].as_ref());
        if above.next().is_some_and(|step| !leaves(step)) {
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

    fn register(&mut self, to: usize, at: usize, step: &Step<'a>, n: u8, want: &mut Want) -> bool {
        let search = self.search;
        if is_call(step.name) || matches!(step.name, "svc" | "swi") {
            if n == 0 {
                self.reach(to, Root::Call(at), *want);
            }
            if n < 2 && is_call(step.name) {
                match step.ops.first() {
                    Some(Operand::Sym(name, 0)) => {
                        for &end in search.ends(search.memory.label_of(name).0).iter() {
                            self.go(to, end, Place::Reg(n), *want);
                        }
                    }
                    Some(Operand::Reg(_)) => {
                        let from = self.node(Key::Returned(n, want.offset()));
                        self.anywhere(from, to, *want);
                    }
                    _ => {}
                }
            }
            return !(search.kept(n) || n == SP || !is_call(step.name) && n != 0);
        }
        if let Some(t) = &step.transfer {
            if !t.store && t.pieces.iter().any(|p| p.place == Place::Reg(n)) {
                self.load(to, at, step, Place::Reg(n), *want);
                return true;
            }
            if n != t.base {
                return !t.store && matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
            }
            if let Some(by) = t.change {
                *want = want.plus(by);
            }
            if let (true, Want::Memory(by)) = (t.store, *want) {
                for place in t.at(by.zip(t.offset).map(|(a, b)| a - b)) {
                    self.go(to, at, place, Want::Value(Some(0)));
                }
            }
            // Something else may have written there since.
            return false;
        }
        if copy::parse(step.name).is_some() {
            *want = want.plus(None);
            return false;
        }
        let compares = matches!(
            step.name,
            "cmp" | "cmn" | "tst" | "teq" | "ccmp" | "ccmn" | "cbz" | "cbnz" | "tbz" | "tbnz"
        );
        let writes = matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
        if compares || !writes {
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
        let (unmoved, want) = (*want, want.plus(by));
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
                    self.reach(to, Root::Label(name), unmoved.plus(Some(past)));
                }
                _ => {}
            }
        }
        true
    }

    fn vector(&mut self, to: usize, at: usize, step: &Step<'a>, place: Place, want: Want) -> bool {
        if let Some(t) = &step.transfer {
            let loads = !t.store && t.pieces.iter().any(|p| p.holds(place).is_some());
            if loads {
                self.load(to, at, step, place, want);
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
        let want = want.plus(moves.then_some(0));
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

    fn load(&mut self, to: usize, at: usize, step: &Step<'a>, place: Place, want: Want) {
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
                    self.reach(to, Root::Label(name), want.plus(Some(by)));
                }
            }
            Some(Operand::Sym(name, by)) => {
                let cell = self.cell(Root::Label(name), past.map(|past| by + past));
                self.loaded(to, cell, want);
            }
            Some(Operand::Mem {
                offset: Offset::Reloc(Reloc::GotLo12, name, by),
                ..
            }) => self.reach(to, Root::Label(name), want.plus(Some(*by))),
            Some(Operand::Mem {
                offset: Offset::Reloc(_, name, by),
                ..
            }) => {
                let cell = self.cell(Root::Label(name), past.map(|past| by + past));
                self.loaded(to, cell, want);
            }
            _ => {
                let mut through = |n: u8, offset| {
                    if n <= SP {
                        let from = self.memory(at, Place::Reg(n), offset);
                        self.loaded(to, from, want);
                    }
                };
                through(t.base, sum(t.offset, past));
                if let Some(g) = super::index(step.ops) {
                    through(g, None);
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
