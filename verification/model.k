import std;
import search_suggest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let ids: i64[2] = [20, 10];
    var idx: i64 = 0;
    for w0 in 1..4 {
        for w1 in 1..4 {
            for mw in 0..4 {
                let ws: i64[2] = [w0, w1];
                let exp = mw <= 3;
                let cnt = if mw == 3 && w0 == 1 && w1 == 1 { 0 } else { 2 };
                let ok_exp = cnt > 0;
                var q:   i64 = 0;
                var bid: i64 = -1;
                var bw:  i64 = 0;
                if ok_exp {
                    if w0 >= mw { q += 1; bid = 20; bw = w0; }
                    if w1 >= mw {
                        q += 1;
                        if w1 > bw || (w1 == bw && 10 < bid) || bid == -1 { bid = 10; bw = w1; }
                    }
                }
                let r = search_suggest::rank_terms(ids[..], ws[..], cnt, mw);
                let post = if ok_exp {
                    r.rc == 0 && r.qualified == q && r.top_id == bid && r.top_weight == bw
                } else {
                    r.rc > 0 && r.top_id == -1
                };
                law(idx, ok_exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
