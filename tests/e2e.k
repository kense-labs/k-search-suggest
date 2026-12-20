import std;
import search_suggest from "..";

fn main() {
    let ids: i64[3] = [30, 10, 20];
    let ws:  i64[3] = [50, 50, 20];
    let r = search_suggest::rank_terms(ids[..], ws[..], 3, 25);
    assert(r.ok && r.qualified == 2 && r.top_id == 10 && r.top_weight == 50);

    let bad = search_suggest::rank_terms(ids[..], ws[..], 0, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(search_suggest::suggest_diagnostic(bad.rc) == "invalid candidate count or negative term weight");
    print("E2E OK");
}
