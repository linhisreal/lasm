//! Decimal numbers in formats Rust has no type for, rounded once.

use std::cmp::Ordering;

/// A whole number in 32-bit digits, the lowest first and none of them zero at the end.
#[derive(Clone)]
struct Big(Vec<u32>);

impl Big {
    /// `self * by + more`
    fn step(&mut self, by: u32, more: u32) {
        let mut carry = u64::from(more);
        for digit in &mut self.0 {
            carry += u64::from(*digit) * u64::from(by);
            *digit = carry as u32;
            carry >>= 32;
        }
        if carry > 0 {
            self.0.push(carry as u32);
        }
    }

    fn bits(&self) -> i64 {
        let top = self.0.last().map_or(0, |d| d.leading_zeros());
        32 * self.0.len() as i64 - i64::from(top)
    }

    fn shifted(&self, by: i64) -> Big {
        let mut out = vec![0; by as usize / 32];
        out.extend(&self.0);
        let mut out = Big(out);
        out.step(1 << (by % 32), 0);
        out
    }

    fn order(&self, other: &Big) -> Ordering {
        let length = self.0.len().cmp(&other.0.len());
        length.then_with(|| self.0.iter().rev().cmp(other.0.iter().rev()))
    }

    fn subtract(&mut self, other: &Big) {
        let mut borrow = false;
        for (at, digit) in self.0.iter_mut().enumerate() {
            let by = other.0.get(at).copied().unwrap_or(0);
            let (first, a) = digit.overflowing_sub(by);
            let (second, b) = first.overflowing_sub(u32::from(borrow));
            (*digit, borrow) = (second, a || b);
        }
        while self.0.last() == Some(&0) {
            self.0.pop();
        }
    }
}

/// The biased exponent and the fraction, whose top bit counts, of a number without a sign in a
/// format with `precision` bits of fraction and an exponent of `width` bits.
pub(super) fn decimal(text: &str, precision: u32, width: u32) -> Option<(u32, u64)> {
    let (digits, power) = match text.split_once(['e', 'E']) {
        Some((digits, power)) => (digits, power.parse::<i64>().ok()?),
        None => (text, 0),
    };
    let (whole, part) = digits.split_once('.').unwrap_or((digits, ""));
    if whole.len() + part.len() == 0 {
        return None;
    }
    let mut above = Big(Vec::new());
    for c in whole.chars().chain(part.chars()) {
        above.step(10, c.to_digit(10)?);
    }
    let infinity = ((1 << width) - 1, 1 << (precision - 1));
    let power = power - part.len() as i64;
    if above.0.is_empty() || power + (whole.len() + part.len()) as i64 <= -10_000 {
        return Some((0, 0));
    } else if power > 10_000 {
        return Some(infinity);
    }
    let mut below = Big(vec![1]);
    let scaled = if power < 0 { &mut below } else { &mut above };
    for _ in 0..power.abs() {
        scaled.step(10, 0);
    }
    // Two or three bits more than the fraction has, and whether anything is left after them.
    let extra = i64::from(precision) + 2 - (above.bits() - below.bits());
    if extra > 0 {
        above = above.shifted(extra);
    } else {
        below = below.shifted(-extra);
    }
    let mut quotient = 0u128;
    for bit in (0..=precision + 3).rev() {
        let part = below.shifted(i64::from(bit));
        if above.order(&part) != Ordering::Less {
            above.subtract(&part);
            quotient |= 1 << bit;
        }
    }
    let bias = (1i64 << (width - 1)) - 1;
    let top = 127 - i64::from(quotient.leading_zeros()) - extra;
    let unit = top.max(1 - bias) - i64::from(precision) + 1;
    let drop = (unit + extra).min(127) as u32;
    let half = 1u128 << (drop - 1);
    let (mut fraction, rest) = (quotient >> drop, quotient & (2 * half - 1));
    if rest > half || rest == half && (!above.0.is_empty() || fraction & 1 == 1) {
        fraction += 1;
    }
    let mut exponent = unit + i64::from(precision) - 1 + bias;
    if fraction >> precision == 1 {
        fraction /= 2;
        exponent += 1;
    } else if fraction >> (precision - 1) == 0 {
        exponent = 0;
    }
    if exponent >= (1 << width) - 1 {
        return Some(infinity);
    }
    Some((exponent as u32, fraction as u64))
}

#[cfg(test)]
mod tests {
    use super::decimal;

    #[test]
    fn numbers_of_80_bits() {
        let of = |text| decimal(text, 64, 15);
        assert_eq!(of("1.5"), Some((0x3FFF, 0xC000_0000_0000_0000)));
        assert_eq!(of("0.1"), Some((0x3FFB, 0xCCCC_CCCC_CCCC_CCCD)));
        assert_eq!(
            of("3.14159265358979323846"),
            Some((0x4000, 0xC90F_DAA2_2168_C235))
        );
        assert_eq!(of("1e4932"), Some((0x7FFE, 0xD72C_B2A9_5C7E_F6CD)));
        assert_eq!(of("1e4933"), Some((0x7FFF, 1 << 63)));
        assert_eq!(of("3.6e-4951"), Some((0, 1)));
        assert_eq!(of("1e-4960"), Some((0, 0)));
        assert_eq!(of("0"), Some((0, 0)));
        assert_eq!(of("one"), None);
    }

    #[test]
    fn doubles_as_rust_rounds_them() {
        for text in [
            "0.1",
            "2.5e-324",
            "2.4e-324",
            "1.7976931348623157e308",
            "1e309",
            "9007199254740993",
            "2.2250738585072011e-308",
            "123456789.123456789e-20",
            "4.35",
            "1e23",
        ] {
            let (exponent, fraction) = decimal(text, 53, 11).unwrap();
            let bits = u64::from(exponent) << 52 | fraction & ((1 << 52) - 1);
            assert_eq!(bits, text.parse::<f64>().unwrap().to_bits(), "{text}");
        }
    }
}
