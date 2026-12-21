namespace pixels_blur;

import std;
import .internal.pixels_blur_core;

struct BlurResult {
    ok:          bool = false,
    rc:          i64  = 0,
    window_size: i64  = 0,
    center_val:  i64  = 0,
    edge_val:    i64  = 0,
}

inline fn blur_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_signal_row"; }
    if rc == 2 { return "invalid_blur_radius"; }
    return "unknown_error";
}

inline fn blur_radius(row: const i64[:], radius: i64) -> BlurResult {
    if row.len == 0 || row.len > 1024 {
        return BlurResult { ok: false, rc: 1, .. };
    }
    if radius < 0 || radius > 16 {
        return BlurResult { ok: false, rc: 2, .. };
    }
    let mid = row.len / 2;
    return BlurResult {
        ok:          true,
        rc:          0,
        window_size: 2 * radius + 1,
        center_val:  pixels_blur_core::blur_at(row, mid, radius),
        edge_val:    pixels_blur_core::blur_at(row, 0, radius),
    };
}
