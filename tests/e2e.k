import std;
import async_queue from "..";

fn main() {
    var q = async_queue::MpscQueue { cap: 2, .. };
    var v: i64 = 0;
    // 01: enqueue up to cap, reject overflow without corrupting head
    assert(async_queue::try_enqueue(q, 10) == 0);
    assert(async_queue::try_enqueue(q, 20) == 0);
    let rc_full = async_queue::try_enqueue(q, 30);
    assert(rc_full == 2 && async_queue::queue_diagnostic(rc_full) == "queue full");

    // 02: FIFO wrap-around
    assert(async_queue::try_dequeue(q, v) == 0 && v == 10);
    assert(async_queue::try_enqueue(q, 30) == 0);
    assert(async_queue::try_dequeue(q, v) == 0 && v == 20);
    assert(async_queue::try_dequeue(q, v) == 0 && v == 30);

    // 03: closed queue rejects new enqueue
    async_queue::close_queue(q);
    assert(async_queue::try_enqueue(q, 40) == 1);

    // 04: dequeue on empty & diagnostics
    let rc_empty = async_queue::try_dequeue(q, v);
    assert(rc_empty == 3 && async_queue::queue_diagnostic(rc_empty) == "queue empty");
    assert(async_queue::queue_diagnostic(0) == "ok");
    assert(async_queue::queue_diagnostic(1) == "queue closed or invalid cap");

    // 05: peek, len, state helpers, reset
    assert(async_queue::is_closed(q) && async_queue::is_empty(q) && async_queue::queue_len(q) == 0);
    async_queue::reset(q);
    assert(!async_queue::is_closed(q) && async_queue::try_enqueue(q, 55) == 0 && async_queue::try_enqueue(q, 66) == 0);
    assert(async_queue::is_full(q) && async_queue::queue_len(q) == 2 && async_queue::peek_front(q, v) == 0 && v == 55);
    print("E2E OK");
}
