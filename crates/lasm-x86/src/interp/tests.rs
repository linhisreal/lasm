use lasm_ir::FloatOp;

use super::*;

#[test]
fn control_bit_7_rounds_ties_away() {
    let half_ulp = [0, 0x3FF0_0000, 0, 0x3CA0_0000];
    let away = float(FloatOp::Add, 64, &[&half_ulp[..], &[128]].concat()).unwrap();
    assert_eq!(away, [1, 0x3FF0_0000, 32]);
    let even = float(FloatOp::Add, 64, &[&half_ulp[..], &[0]].concat()).unwrap();
    assert_eq!(even, [0, 0x3FF0_0000, 32]);
}
