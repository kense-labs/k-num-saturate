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
    // Exercise clamp, saturating_mul, saturating_div, saturating_neg, saturating_abs
    var r2 = num_saturate::SatResult { .. };
    let rc1 = num_saturate::clamp(9, -5, 5, r2);
    law(k, true, r2.saturated, rc1 == 0 && r2.value == 5);
    k += 1;
    let rc2 = num_saturate::saturating_mul(3, -4, -10, 10, r2);
    law(k, true, r2.saturated, rc2 == 0 && r2.value == -10);
    k += 1;
    let rc3 = num_saturate::saturating_div(12, 3, -5, 5, r2);
    law(k, false, r2.saturated, rc3 == 0 && r2.value == 4);
    k += 1;
    let rc4 = num_saturate::saturating_neg(-7, -5, 5, r2);
    law(k, true, r2.saturated, rc4 == 0 && r2.value == 5);
    k += 1;
    let rc5 = num_saturate::saturating_abs(-3, 0, 5, r2);
    law(k, false, r2.saturated, rc5 == 0 && r2.value == 3);
}
