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
    print("E2E OK");
}
