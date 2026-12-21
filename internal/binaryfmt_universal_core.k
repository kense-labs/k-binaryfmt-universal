namespace binaryfmt_universal_core;

import std;

inline fn fits(total: i64, off: i64, sz: i64) -> bool {
    return off >= 0 && sz > 0 && off <= total && sz <= total - off;
}

inline fn u32_be(b: const u8[:], pos: i64) -> i64 {
    let p1 = pos + 1; let p2 = pos + 2; let p3 = pos + 3;
    let b0: i64 = if pos >= 0 && pos < b.len { b[pos] } else { 0 };
    let b1: i64 = if p1 >= 0 && p1 < b.len { b[p1] } else { 0 };
    let b2: i64 = if p2 >= 0 && p2 < b.len { b[p2] } else { 0 };
    let b3: i64 = if p3 >= 0 && p3 < b.len { b[p3] } else { 0 };
    return (b0 << 24) | (b1 << 16) | (b2 << 8) | b3;
}
