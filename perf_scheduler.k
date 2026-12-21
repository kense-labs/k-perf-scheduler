namespace perf_scheduler;

import std;
import .internal.perf_scheduler_core;

struct SchedDelay {
    ok:      bool = false,
    rc:      i64  = 0,
    mean_us: i64  = 0,
    max_us:  i64  = 0,
}

inline fn scheduler_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "insufficient scheduler samples (<3) or run timestamp precedes wakeup";
}

inline fn ready_delay(wake_ts: const i64[:], run_ts: const i64[:]) -> SchedDelay {
    if wake_ts.len < 3 || wake_ts.len != run_ts.len {
        return SchedDelay { ok: false, rc: 1, .. };
    }
    var sum:   i64 = 0;
    var max_d: i64 = 0;
    for i in 0..wake_ts.len {
        if !perf_scheduler_core::delay_valid(wake_ts[i], run_ts[i]) {
            return SchedDelay { ok: false, rc: 1, .. };
        }
        let d = run_ts[i] - wake_ts[i];
        sum += d;
        if d > max_d { max_d = d; }
    }
    return SchedDelay { ok: true, rc: 0, mean_us: sum / wake_ts.len, max_us: max_d };
}
