use lasm_ir::Addr;

use super::pointers::{self, Signs};
use super::{status, sve, tags};
use crate::a32::native::Plan;
use crate::a64::parser::Item;
use crate::common::Isa;

/// What a program does anywhere that changes how each of its instructions is lowered.
#[derive(Clone, Copy)]
pub(crate) struct Traits {
    pub(crate) isa: Isa,
    /// It has Thumb code, so a branch through a register may carry the Thumb bit.
    pub(crate) interworks: bool,
    /// Jumps to registers drop the Thumb bit even through `lr`, which calls set.
    pub(crate) odd_links: bool,
    /// Jumps to registers may lead to code the program wrote, so they keep the Thumb bit.
    pub(crate) rewrites: bool,
    /// It reads or writes the floating-point control or status register.
    pub(crate) tracks: bool,
    /// It reads A32's GE flags, and its Q flag.
    pub(crate) sees_ge: bool,
    pub(crate) sees_q: bool,
    /// It has memory tags.
    pub(crate) tagged: bool,
    /// It sets `tpidr_el0`, which is 0 otherwise.
    pub(crate) thread: bool,
    pub(crate) signs: Signs,
    /// It needs the slots of SVE and SME, and of `tpidr_el0`.
    pub(crate) scalable: bool,
    /// The bytes of an SVE vector.
    pub(crate) vector: u32,
    /// The runtime runs the instructions on scalable vectors.
    pub(crate) interprets: bool,
    /// Where SME's `za` is in memory.
    pub(crate) za: Option<Addr>,
}

impl Traits {
    /// `end` is where the program's own memory ends.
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
        let (sees_ge, sees_q) = match isa {
            Isa::A32 if plan.rewrites => (true, true),
            Isa::A32 => crate::a32::dsp::sees(items),
            Isa::A64 => (false, false),
        };
        let thread = a64 && status::sets_thread(items, plan.rewrites);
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
            tagged: a64 && tags::uses(items),
            thread,
            signs: if a64 {
                pointers::signs(items)
            } else {
                Signs::Nothing
            },
            scalable: scalable || wide || thread,
            vector: if wide { vector } else { sve::SHORT.into() },
            interprets: wide && (vector > sve::LONG.into() || sve::resizes(items)),
            // SME's own memory comes last.
            za: (a64 && sve::uses_za(items)).then(|| end.next_multiple_of(16)),
        }
    }

    /// Vectors are longer than 128 bits.
    pub(crate) fn wide(&self) -> bool {
        self.vector > sve::SHORT.into()
    }

    /// Their second 128 bits are in slots too.
    pub(crate) fn long(&self) -> bool {
        self.wide() && !self.interprets
    }
}
