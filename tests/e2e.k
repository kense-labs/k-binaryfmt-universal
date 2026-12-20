import std;
import binaryfmt_universal from "..";

fn main() {
    let fat: u8[28] = [
        202, 254, 186, 190, 0, 0, 0, 1,
        0, 0, 0, 12, 0, 0, 0, 20, 0, 0, 0, 8,
        1, 2, 3, 4, 5, 6, 7, 8,
    ];
    let r = binaryfmt_universal::select_arch(fat[..], 12);
    assert(r.ok && r.offset == 20 && r.size == 8);

    let oob: u8[28] = [
        202, 254, 186, 190, 0, 0, 0, 1,
        0, 0, 0, 12, 0, 0, 0, 20, 0, 0, 0, 16,
        1, 2, 3, 4, 5, 6, 7, 8,
    ];
    let bad = binaryfmt_universal::select_arch(oob[..], 12);
    assert(!bad.ok && bad.rc == 2);
    assert(binaryfmt_universal::universal_diagnostic(bad.rc) == "selected architecture slice exceeds file length");
    assert(binaryfmt_universal::universal_diagnostic(99) == "requested CPU architecture not present in universal binary");
    let bad_m: u8[4] = [0, 0, 0, 0];
    let e1a = binaryfmt_universal::select_arch(bad_m[..], 12);
    assert(!e1a.ok && e1a.rc == 1);
    let bad_n: u8[8] = [202, 254, 186, 190, 0, 0, 0, 0];
    let e1b = binaryfmt_universal::select_arch(bad_n[..], 12);
    assert(!e1b.ok && e1b.rc == 1);
    let nf = binaryfmt_universal::select_arch(fat[..], 99);
    assert(!nf.ok && nf.rc == 3);
    print("E2E OK");
}
