namespace verify_dfa;

import std;
import .internal.verify_dfa_core;

struct DfaStep {
    ok:         bool = false,
    rc:         i64  = 0,
    next_state: i64  = -1,
    accepted:   bool = false,
}

inline fn dfa_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "state_or_symbol_out_of_bounds"; }
    if rc == 2 { return "undefined_transition"; }
    return "unknown_error";
}

// trans has size num_states * alphabet
inline fn step_state(num_states: i64, alphabet: i64, trans: const i64[:], accept_mask: i64, state: i64, sym: i64) -> DfaStep {
    if num_states <= 0 || alphabet <= 0 || trans.len < num_states * alphabet {
        return DfaStep { ok: false, rc: 1, .. };
    }
    if state < 0 || state >= num_states || sym < 0 || sym >= alphabet {
        return DfaStep { ok: false, rc: 1, .. };
    }
    let nxt = trans[state * alphabet + sym];
    if nxt < 0 || nxt >= num_states {
        return DfaStep { ok: false, rc: 2, next_state: -1, accepted: false };
    }
    let accepted = verify_dfa_core::is_accept(accept_mask, nxt);
    return DfaStep { ok: true, rc: 0, next_state: nxt, accepted: accepted };
}
