import std;
import pixels_blur from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let flat:  i64[5] = [80, 80, 80, 80, 80];
    let empty: i64[0] = [];
    let rads:  i64[5] = [-1, 0, 1, 2, 20];
    for li in 0..2 {
        for ri in 0..5 {
            let rad = rads[ri];
            let res = if li == 0 {
                pixels_blur::blur_radius(empty[..], rad)
            } else {
                pixels_blur::blur_radius(flat[..], rad)
            };
            let exp = (li == 1) && (rad >= 0 && rad <= 16);
            let post = if exp {
                res.rc == 0 && res.center_val == 80 && res.edge_val == 80 && res.window_size == 2 * rad + 1
            } else {
                res.rc > 0 && res.window_size == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
