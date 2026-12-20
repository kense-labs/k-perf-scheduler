import std;
import perf_scheduler from "..";

fn main() {
    let w = [10, 20, 30];
    let r = [12, 22, 130]; // delays: 2, 2, 100 -> mean=34, max=100
    let s = perf_scheduler::ready_delay(w[..], r[..]);
    assert(s.ok && s.mean_us == 34 && s.max_us == 100);

    let inv = [12, 19, 130];
    let bad = perf_scheduler::ready_delay(w[..], inv[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(perf_scheduler::scheduler_diagnostic(bad.rc) == "insufficient scheduler samples (<3) or run timestamp precedes wakeup");
    let short_w = [10, 20];
    let short_r = [12, 22];
    let e1 = perf_scheduler::ready_delay(short_w[..], short_r[..]);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
