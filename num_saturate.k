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

inline fn clamp(val: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    out = SatResult { .. };
    if !num_saturate_core::valid_bounds(lo, hi) { return 1; }
    if val > hi {
        out = SatResult { value: hi, saturated: true };
        return 0;
    }
    if val < lo {
        out = SatResult { value: lo, saturated: true };
        return 0;
    }
    out = SatResult { value: val, saturated: false };
    return 0;
}

inline fn saturating_mul(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    return clamp(a * b, lo, hi, out);
}

inline fn saturating_div(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    out = SatResult { .. };
    if !num_saturate_core::valid_bounds(lo, hi) || b == 0 { return 1; }
    return clamp(a / b, lo, hi, out);
}

inline fn saturating_neg(a: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    return clamp(-a, lo, hi, out);
}

inline fn saturating_abs(a: i64, lo: i64, hi: i64, out: SatResult&) -> i64 {
    let mag = if a < 0 { -a } else { a };
    return clamp(mag, lo, hi, out);
}
