namespace binaryfmt_universal;

import std;
import .internal.binaryfmt_universal_core;

struct ArchSlice {
    ok:     bool = false,
    rc:     i64  = 0,
    offset: i64  = 0,
    size:   i64  = 0,
}

inline fn universal_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid universal binary 0xCAFEBABE header"; }
    if rc == 2 { return "selected architecture slice exceeds file length"; }
    return "requested CPU architecture not present in universal binary";
}

// Fat header: [0xCA,0xFE,0xBA,0xBE, nfat_arch(4 BE)], entry(12B): [cputype(4 BE), offset(4 BE), size(4 BE)]
inline fn select_arch(b: const u8[:], want_cpu: i64) -> ArchSlice {
    if b.len < 8 || b[0] != 202 || b[1] != 254 || b[2] != 186 || b[3] != 190 {
        return ArchSlice { ok: false, rc: 1, .. };
    }
    let n = binaryfmt_universal_core::u32_be(b, 4);
    if n <= 0 || !binaryfmt_universal_core::fits(b.len, 8, n * 12) {
        return ArchSlice { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        let pos = 8 + i * 12;
        let cpu = binaryfmt_universal_core::u32_be(b, pos);
        let off = binaryfmt_universal_core::u32_be(b, pos + 4);
        let sz = binaryfmt_universal_core::u32_be(b, pos + 8);
        if cpu == want_cpu {
            if !binaryfmt_universal_core::fits(b.len, off, sz) {
                return ArchSlice { ok: false, rc: 2, .. };
            }
            return ArchSlice { ok: true, rc: 0, offset: off, size: sz };
        }
    }
    return ArchSlice { ok: false, rc: 3, .. };
}
