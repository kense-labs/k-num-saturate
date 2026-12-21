namespace num_saturate;
import std;
import .internal.num_saturate_core;

struct SatResult {
    value:     i64  = 0,
    saturated: bool = false,
}

inline fn saturate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid saturation bounds (lo > hi)";
}

inline fn saturating_add(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    out = SatResult { .. };
    if !num_saturate_core::valid_bounds(lo, hi) {
        return 1;
    }
    let raw = a + b;
    if raw > hi {
        out = SatResult { value: hi, saturated: true };
        return 0;
    }
    if raw < lo {
        out = SatResult { value: lo, saturated: true };
        return 0;
    }
    out = SatResult { value: raw, saturated: false };
    return 0;
}

inline fn saturating_sub(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    return saturating_add(a, -b, lo, hi, out);
}
