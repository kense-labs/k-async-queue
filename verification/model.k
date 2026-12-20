import std;
import async_queue from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for cap in 1..4 {
        for cl in 0..2 {
            for pre in 0..4 {
                let n = if pre > cap { cap } else { pre };
                var q = async_queue::MpscQueue { cap: cap, .. };
                for i in n { let _ = async_queue::try_enqueue(q, i + 1); }
                if cl == 1 { async_queue::close_queue(q); }
                let want = cl == 0 && n < cap;
                let rc = async_queue::try_enqueue(q, 99);
                var ok = true;
                if want {
                    if rc != 0 || q.len != n + 1 { ok = false; }
                } else {
                    if rc == 0 || q.len != n { ok = false; }
                }
                if n > 0 {
                    var head_v: i64 = 0;
                    if async_queue::try_dequeue(q, head_v) != 0 || head_v != 1 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
}
