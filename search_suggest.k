namespace search_suggest;

import std;
import .internal.search_suggest_core;

struct SuggestRank {
    ok:         bool = false,
    rc:         i64  = 0,
    qualified:  i64  = 0,
    top_id:     i64  = -1,
    top_weight: i64  = 0,
}

inline fn suggest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid candidate count or negative term weight";
}

inline fn rank_terms(ids: const i64[:], weights: const i64[:], count: i64, min_weight: i64) -> SuggestRank {
    if count <= 0 || count > ids.len || count > weights.len || min_weight < 0 || !search_suggest_core::valid_weights(weights, count) {
        return SuggestRank { ok: false, rc: 1, qualified: 0, top_id: -1, top_weight: 0 };
    }
    var qual:    i64 = 0;
    var best_id: i64 = -1;
    var best_w:  i64 = -1;
    for i in 0..count {
        let w = weights[i];
        if w >= min_weight { qual += 1; }
        if w >= min_weight && (w > best_w || (w == best_w && ids[i] < best_id)) {
            best_w = w;
            best_id = ids[i];
        }
    }
    return SuggestRank { ok: true, rc: 0, qualified: qual, top_id: best_id, top_weight: if qual > 0 { best_w } else { 0 } };
}
