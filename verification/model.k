import std;
import binaryfmt_universal from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let szs: u8[3] = [0, 8, 12];
    let cpus = [7, 12];
    for mag in 0..2 {
        for si in 0..3 {
            for ci in 0..2 {
                let m0: u8 = if mag == 1 { 202 } else { 0 };
                let sz = szs[si];
                let fat: u8[28] = [
                    m0, 254, 186, 190, 0, 0, 0, 1,
                    0, 0, 0, 12, 0, 0, 0, 20, 0, 0, 0, sz,
                    1, 2, 3, 4, 5, 6, 7, 8,
                ];
                let want = cpus[ci];
                let sv: i64 = sz;
                let exp = mag == 1 && want == 12 && sv > 0 && 20 + sv <= 28;
                let r = binaryfmt_universal::select_arch(fat[..], want);
                let post = if exp { r.rc == 0 && r.offset == 20 && r.size == sv } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
