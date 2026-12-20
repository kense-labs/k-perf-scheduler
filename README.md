# k-perf-scheduler

K1199 · 调度延迟分析 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

调度延迟（runqueue ready-to-run）分析器，校验唤醒与上核时间戳顺序并统计均值与最大调度延迟。

## 架构与安装

根门面 [`perf_scheduler.k`](perf_scheduler.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_scheduler;`：

```sh
k add kense-labs/k-perf-scheduler --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_scheduler.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 次唤醒/上核时间戳序列（含逆序与显著慢延迟）共 24 组调度延迟统计。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
