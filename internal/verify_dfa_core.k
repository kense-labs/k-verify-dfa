namespace verify_dfa_core;

import std;

inline fn is_accept(mask: i64, st: i64) -> bool {
    return ((mask >> st) & 1) != 0;
}
