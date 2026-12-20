import std;
import perf_scheduler from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let r0s = [5, 10, 15];
    let r2s = [25, 30, 80, 130];
    for i0 in 0..3 {
        for i2 in 0..4 {
            let w = [10, 20, 30];
            let r = [r0s[i0], 25, r2s[i2]];
            let exp = r0s[i0] >= 10 && r2s[i2] >= 30;
            let d0 = r0s[i0] - 10;
            let d1 = 5;
            let d2 = r2s[i2] - 30;
            let wm = max(d0, max(d1, d2));
            let res = perf_scheduler::ready_delay(w[..], r[..]);
            let post = if exp { res.rc == 0 && res.max_us == wm && res.mean_us == (d0 + d1 + d2) / 3 } else { res.rc == 1 };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
