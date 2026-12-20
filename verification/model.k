import std;
import num_saturate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let vals: i64[6] = [-6, -3, 0, 2, 3, 6];
    for ai in 6 {
        for bi in 6 {
            let a = vals[ai];
            let b = vals[bi];
            let raw = a + b;
            let want_sat = raw < -5 || raw > 5;
            let exp_val = if raw < -5 { -5 } else { if raw > 5 { 5 } else { raw } };
            var r = num_saturate::SatResult { .. };
            let rc = num_saturate::saturating_add(a, b, -5, 5, r);
            let ok = rc == 0 && r.value == exp_val && r.value >= -5 && r.value <= 5;
            law(k, want_sat, r.saturated, ok);
            k += 1;
        }
    }
}
