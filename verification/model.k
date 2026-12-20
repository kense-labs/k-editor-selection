import std;
import editor_selection from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dl_i in 0..2 {
        for e1_i in 0..3 {
            for s2_i in 0..4 {
                for e2_i in 0..2 {
                    let dl = if dl_i == 0 { 10 } else { 20 };
                    let e1 = if e1_i == 0 { 4 } else if e1_i == 1 { 8 } else { 15 };
                    let s2 = s2_i * 4;
                    let e2 = s2 + (if e2_i == 0 { 2 } else { 4 });
                    let exp = e1 <= dl && s2 <= dl && e2 <= dl;
                    let r = editor_selection::select_range(dl, 2, e1, s2, e2);
                    let alo = if 2 <= s2 { 2 } else { s2 };
                    let ahi = if 2 <= s2 { e1 } else { e2 };
                    let blo = if 2 <= s2 { s2 } else { 2 };
                    let bhi = if 2 <= s2 { e2 } else { e1 };
                    let ov = blo <= ahi;
                    let post = if exp {
                        r.rc == 0 && r.merged == ov && r.count == (if ov { 1 } else { 2 }) && r.total_chars >= 0
                    } else {
                        r.rc == 1 && r.count == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
