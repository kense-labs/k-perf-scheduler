namespace perf_scheduler_core;

import std;

inline fn delay_valid(wake: i64, run: i64) -> bool {
    return wake >= 0 && run >= wake;
}
