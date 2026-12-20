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
    print("E2E OK");
}
