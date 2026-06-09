use lasm_ir::SimdOp;

const fn gmul(mut a: u8, mut b: u8) -> u8 {
    let mut p = 0;
    while b != 0 {
        if b & 1 != 0 {
            p ^= a;
        }
        a = a << 1 ^ if a & 0x80 != 0 { 0x1B } else { 0 };
        b >>= 1;
    }
    p
}

const SBOX: [u8; 256] = {
    let mut table = [0; 256];
    let mut x = 0;
    while x < 256 {
        let mut inv = 0u8;
        let mut y = 1;
        while y < 256 {
            if gmul(x as u8, y as u8) == 1 {
                inv = y as u8;
            }
            y += 1;
        }
        table[x] = inv
            ^ inv.rotate_left(1)
            ^ inv.rotate_left(2)
            ^ inv.rotate_left(3)
            ^ inv.rotate_left(4)
            ^ 0x63;
        x += 1;
    }
    table
};

const INV_SBOX: [u8; 256] = {
    let mut table = [0; 256];
    let mut x = 0;
    while x < 256 {
        table[SBOX[x] as usize] = x as u8;
        x += 1;
    }
    table
};

fn sbox(x: u8) -> u8 {
    SBOX[x as usize]
}

fn inv_sbox(x: u8) -> u8 {
    INV_SBOX[x as usize]
}

fn mix(s: [u8; 16], m: [u8; 4]) -> [u8; 16] {
    let mut out = [0; 16];
    for c in 0..4 {
        for r in 0..4 {
            out[4 * c + r] = (0..4).fold(0, |acc, k| acc ^ gmul(m[(k + 4 - r) % 4], s[4 * c + k]));
        }
    }
    out
}

fn aes_round(op: SimdOp, state: [u8; 16], key: [u8; 16]) -> [u8; 16] {
    let decrypt = matches!(op, SimdOp::AesDec | SimdOp::AesDecLast);
    let mut s = [0; 16];
    for c in 0..4 {
        for r in 0..4 {
            let from = if decrypt {
                (c + 4 - r) % 4
            } else {
                (c + r) % 4
            };
            let x = state[4 * from + r];
            s[4 * c + r] = if decrypt { inv_sbox(x) } else { sbox(x) };
        }
    }
    s = match op {
        SimdOp::AesEnc => mix(s, [2, 3, 1, 1]),
        SimdOp::AesDec => mix(s, [14, 11, 13, 9]),
        _ => s,
    };
    std::array::from_fn(|i| s[i] ^ key[i])
}

fn bytes(w: &[u32]) -> [u8; 16] {
    std::array::from_fn(|i| (w[i / 4] >> (8 * (i % 4))) as u8)
}

fn from_bytes(b: [u8; 16]) -> Vec<u32> {
    b.chunks(4)
        .map(|c| u32::from_le_bytes([c[0], c[1], c[2], c[3]]))
        .collect()
}

pub(crate) fn crypto(op: SimdOp, bits: u32, a: &[u32]) -> Option<Vec<u32>> {
    let sub_word = |w: u32| u32::from_le_bytes(w.to_le_bytes().map(sbox));
    Some(match op {
        SimdOp::AesEnc | SimdOp::AesEncLast | SimdOp::AesDec | SimdOp::AesDecLast => {
            from_bytes(aes_round(op, bytes(&a[..4]), bytes(&a[4..8])))
        }
        SimdOp::AesImc => from_bytes(mix(bytes(a), [14, 11, 13, 9])),
        SimdOp::AesKeyGen => {
            let (x1, x3) = (sub_word(a[1]), sub_word(a[3]));
            vec![x1, x1.rotate_right(8) ^ a[4], x3, x3.rotate_right(8) ^ a[4]]
        }
        SimdOp::ClMul => {
            let pick = |w: &[u32], high: bool| {
                let w = if high { &w[2..4] } else { &w[..2] };
                w[0] as u128 | (w[1] as u128) << 32
            };
            let (x, y) = (
                pick(&a[..4], a[8] & 1 != 0),
                pick(&a[4..8], a[8] & 0x10 != 0),
            );
            let p = (0..64)
                .filter(|i| y >> i & 1 != 0)
                .fold(0u128, |acc, i| acc ^ x << i);
            (0..4).map(|i| (p >> (32 * i)) as u32).collect()
        }
        SimdOp::Crc => {
            let data = a[1] as u64 | (a[2] as u64) << 32;
            let mut crc = a[0];
            for i in 0..bits {
                let bit = (crc ^ (data >> i) as u32) & 1;
                crc = crc >> 1 ^ if bit != 0 { 0x82F6_3B78 } else { 0 };
            }
            vec![crc]
        }
        _ => return None,
    })
}
