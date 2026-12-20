import std;
import pixels_blur from "..";

fn main() {
    let flat: i64[5] = [60, 60, 60, 60, 60];
    let r = pixels_blur::blur_radius(flat[..], 2);
    assert(r.ok && r.rc == 0 && r.window_size == 5 && r.center_val == 60 && r.edge_val == 60);

    let e = pixels_blur::blur_radius(flat[..], -1);
    assert(!e.ok && e.rc == 2);
    assert(pixels_blur::blur_diagnostic(e.rc) == "invalid_blur_radius");

    let imp: i64[5] = [0, 0, 90, 0, 0];
    let r2 = pixels_blur::blur_radius(imp[..], 1);
    assert(r2.ok && r2.center_val == 30 && r2.edge_val == 0);
    assert(pixels_blur::blur_diagnostic(0) == "ok");
    assert(pixels_blur::blur_diagnostic(1) == "empty_signal_row");
    assert(pixels_blur::blur_diagnostic(2) == "invalid_blur_radius");
    assert(pixels_blur::blur_diagnostic(99) == "unknown_error");
    let cov_emp: i64[0] = [];
    let cov_e1 = pixels_blur::blur_radius(cov_emp[..], 1);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
