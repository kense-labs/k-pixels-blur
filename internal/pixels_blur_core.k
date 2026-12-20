namespace pixels_blur_core;

import std;

fn clamp_idx(i: i64, n: i64) -> i64 {
    if i < 0 { return 0; }
    if i >= n { return n - 1; }
    return i;
}

fn blur_at(src: const i64[:], pos: i64, radius: i64) -> i64 {
    let win = 2 * radius + 1;
    var acc: i64 = 0;
    for d in -radius..(radius + 1) {
        acc += src[clamp_idx(pos + d, src.len)];
    }
    return acc / win;
}
