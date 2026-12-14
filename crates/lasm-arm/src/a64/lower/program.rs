use lasm_asm::prelude::watches_faults;
use lasm_ir::Addr;

use super::pointers::{self, Signs};
use super::prelude::referenced_symbols;
use super::{status, sve, tags};
use crate::a32::native::Plan;
use crate::a64::parser::Item;
use crate::common::Isa;

#[derive(Clone, Copy)]
pub(crate) struct Traits {
    pub(crate) isa: Isa,
    pub(crate) interworks: bool,
    // Jumps to registers drop the Thumb bit even through `lr`, which calls set.
    pub(crate) odd_links: bool,
    // Jumps to registers may lead to code the program wrote, so they keep the Thumb bit.
    pub(crate) rewrites: bool,
    pub(crate) tracks: bool,
    pub(crate) sees_ge: bool,
    pub(crate) sees_q: bool,
    // Whether a handler may look at the registers after a fault.
    pub(crate) faults: bool,
    pub(crate) tagged: bool,
    pub(crate) thread: bool,
    pub(crate) signs: Signs,
    pub(crate) scalable: bool,
    pub(crate) vector: u32,
    pub(crate) interprets: bool,
    pub(crate) za: Option<Addr>,
}

impl Traits {
    pub(super) fn new(
        items: &[Item],
        user: usize,
        isa: Isa,
        plan: &Plan,
        vector: u32,
        end: Addr,
    ) -> Self {
        let a64 = isa == Isa::A64;
        let has_thumb = |item: &Item| crate::a32::sets_thumb(&item.kind) == Some(true);
        let interworks = !a64 && items[..user].iter().any(has_thumb);
        let faults = watches_faults(&items[..user], referenced_symbols);
        let (sees_ge, sees_q) = match isa {
            Isa::A32 if plan.rewrites || faults => (true, true),
            Isa::A32 => crate::a32::dsp::sees(items),
            Isa::A64 => (false, false),
        };
        let threads = lasm_asm::threads::starts(items);
        let thread = threads || a64 && status::sets_thread(items, plan.rewrites);
        let scalable = a64 && sve::uses(items);
        // Code the program writes may use SVE where the source doesn't.
        let wide = vector > sve::SHORT.into() && (scalable || plan.rewrites);
        Traits {
            isa,
            interworks,
            odd_links: !plan.inline_data.is_empty() && interworks,
            rewrites: plan.rewrites,
            // Code the program writes may ask what earlier instructions raised.
            tracks: plan.rewrites || status::tracks(items),
            sees_ge,
            sees_q,
            faults,
            tagged: a64 && tags::uses(items),
            thread,
            signs: if a64 {
                pointers::signs(items)
            } else {
                Signs::Nothing
            },
            scalable: scalable || wide || a64 && thread,
            vector: if wide { vector } else { sve::SHORT.into() },
            interprets: wide && (vector > sve::LONG.into() || sve::resizes(items)),
            // SME's own memory comes last.
            za: (a64 && sve::uses_za(items)).then(|| end.next_multiple_of(16)),
        }
    }

    pub(crate) fn wide(&self) -> bool {
        self.vector > sve::SHORT.into()
    }

    pub(crate) fn long(&self) -> bool {
        self.wide() && !self.interprets
    }
}
