import std;
import num_saturate from "..";

fn main() {
    var r = num_saturate::SatResult { .. };
    // 01: exact boundary not saturated; beyond clamps with saturated=true
    assert(num_saturate::saturating_add(3, 2, -5, 5, r) == 0 && r.value == 5 && !r.saturated);
    assert(num_saturate::saturating_add(4, 3, -5, 5, r) == 0 && r.value == 5 && r.saturated);
    assert(num_saturate::saturating_sub(-4, 3, -5, 5, r) == 0 && r.value == -5 && r.saturated);

    // 02: inverted bounds diagnostic
    let rc_b = num_saturate::saturating_add(1, 1, 10, 5, r);
    assert(rc_b == 1 && num_saturate::saturate_diagnostic(rc_b) == "invalid saturation bounds (lo > hi)");

    // 03: zero-width interval [0,0] clamps non-zero
    assert(num_saturate::saturating_add(1, 0, 0, 0, r) == 0 && r.value == 0 && r.saturated);
    print("E2E OK");
}
