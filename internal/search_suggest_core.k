namespace search_suggest_core;

import std;

inline fn valid_weights(ws: const i64[:], n: i64) -> bool {
    for i in 0..n {
        if ws[i] < 0 { return false; }
    }
    return true;
}
