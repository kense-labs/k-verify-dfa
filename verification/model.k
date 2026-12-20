import std;
import verify_dfa from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let tr: i64[6] = [1, 0, 2, 0, 2, -1];
    var idx: i64 = 0;
    for st in 0..4 {
        for sym in 0..3 {
            for mask_i in 0..2 {
                let mask = if mask_i == 0 { 4 } else { 2 };
                let in_b = st < 3 && sym < 2;
                let nxt = if in_b { tr[st * 2 + sym] } else { -1 };
                let exp = in_b && nxt >= 0;
                let acc = exp && (((mask >> nxt) & 1) != 0);
                let r = verify_dfa::step_state(3, 2, tr[..], mask, st, sym);
                let post = if exp {
                    r.rc == 0 && r.next_state == nxt && r.accepted == acc
                } else {
                    r.rc > 0 && !r.accepted
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
