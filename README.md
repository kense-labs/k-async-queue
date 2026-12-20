# k-async-queue

K0156 · 多生产者队列 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界多生产者环形队列，提供非阻塞背压入队、关闭拒收与严格 FIFO 出队，满队列时绝不覆盖未读队首。

## 架构与安装

根门面 [`async_queue.k`](async_queue.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import async_queue;`：

```sh
k add kense-labs/k-async-queue --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](async_queue.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 1..4、开/关状态与已有长度 0..容量下执行入队，核对满队拒绝、关闭拒收与出队顺序保真。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
