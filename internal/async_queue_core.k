namespace async_queue_core;
import std;

inline fn wrap_inc(idx: i64, cap: i64) -> i64 {
    let n = idx + 1;
    return if n >= cap { 0 } else { n };
}
