import std;
import verify_dfa from "..";

fn main() {
    // 3 states, alphabet 2: s0-0->s1, s0-1->s0, s1-0->s2, s1-1->s0, s2-0->s2, s2-1->-1(dead)
    let tr: i64[6] = [1, 0, 2, 0, 2, -1];
    let r1 = verify_dfa::step_state(3, 2, tr[..], 4, 0, 0); // ->1 (not accept)
    assert(r1.ok && r1.next_state == 1 && !r1.accepted);
    let r2 = verify_dfa::step_state(3, 2, tr[..], 4, 1, 0); // ->2 (accept bit 2)
    assert(r2.ok && r2.next_state == 2 && r2.accepted);

    let dead = verify_dfa::step_state(3, 2, tr[..], 4, 2, 1);
    assert(!dead.ok && dead.rc == 2);
    assert(verify_dfa::dfa_diagnostic(dead.rc) == "undefined_transition");
    assert(verify_dfa::dfa_diagnostic(99) == "unknown_error");
    let e1a = verify_dfa::step_state(0, 2, tr[..], 4, 0, 0);
    assert(!e1a.ok && e1a.rc == 1);
    let e1b = verify_dfa::step_state(3, 2, tr[..], 4, -1, 0);
    assert(!e1b.ok && e1b.rc == 1);
    print("E2E OK");
}
