# 多生产者队列接口草案

建议导入名为 `async_queue`。以下为讨论用伪签名，未承诺 K ABI。

```text
try_enqueue(q: MpscQueue&, val: i64) -> i64
try_dequeue(q: MpscQueue&, out: i64&) -> i64
peek_front(q: MpscQueue&, out: i64&) -> i64
close_queue(q: MpscQueue&)
queue_len(q: MpscQueue&) -> i64
is_empty(q: MpscQueue&) -> bool
is_full(q: MpscQueue&) -> bool
is_closed(q: MpscQueue&) -> bool
reset(q: MpscQueue&)
queue_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 任务与调度事件，首个夹具使用「为多生产者队列构造最小有效任务与调度事件，调用 try_enqueue。对照组覆盖一个已完成任务和两个等待任务」 |
| 成功 | 返回完成或取消结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。取消竞争后不得重复通知 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
