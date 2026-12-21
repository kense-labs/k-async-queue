namespace async_queue;
import std;
import .internal.async_queue_core;

struct MpscQueue {
    cap:    i64     = 16,
    head:   i64     = 0,
    tail:   i64     = 0,
    len:    i64     = 0,
    closed: bool    = false,
    buf:    i64[16] = [0; 16],
}

inline fn queue_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "queue closed or invalid cap"; }
    if rc == 2 { return "queue full"; }
    return "queue empty";
}

inline fn try_enqueue(q: MpscQueue&, val: i64) -> i64 {
    if q.closed || q.cap < 1 || q.cap > 16 { return 1; }
    if q.len >= q.cap { return 2; }
    q.buf[(q.tail) & 15] = val;
    q.tail = async_queue_core::wrap_inc(q.tail, q.cap);
    q.len += 1;
    return 0;
}

inline fn try_dequeue(q: MpscQueue&, out: i64&) -> i64 {
    out = 0;
    if q.len == 0 { return 3; }
    out = q.buf[(q.head) & 15];
    q.head = async_queue_core::wrap_inc(q.head, q.cap);
    q.len -= 1;
    return 0;
}

inline fn close_queue(q: MpscQueue&) {
    q.closed = true;
}

inline fn peek_front(q: MpscQueue&, out: i64&) -> i64 {
    out = 0;
    if q.len == 0 { return 3; }
    out = q.buf[(q.head) & 15];
    return 0;
}

inline fn queue_len(q: MpscQueue&) -> i64 { return q.len; }
inline fn is_empty(q: MpscQueue&) -> bool { return q.len == 0; }
inline fn is_full(q: MpscQueue&) -> bool { return q.len >= q.cap; }
inline fn is_closed(q: MpscQueue&) -> bool { return q.closed; }

inline fn reset(q: MpscQueue&) {
    q.head = 0;
    q.tail = 0;
    q.len = 0;
    q.closed = false;
}
