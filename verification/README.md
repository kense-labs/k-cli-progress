# 有限域契约验证

- 实现提交 `ec34751dfab0518cd454aad77606fc1903333494`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为渲染固定宽度进度条，检查进度单调性和终态。总数限 10¹⁵ 以内，支持非交互时仅输出终态。
- [独立判据及枚举](model.k) 生成 100 个观察值，期望为真的有 54 个，为假的有 46 个。
- 输入边界为0 到 9 的总数和进度交叉，检查失败不更改状态。
- 契约文件 SHA-256 为 `5f6138023a9d56837edb5eec61ad13c035b06c078eb25f4c0ef1313e846bea07`。

## 结果

```text
states: 199 generated, 100 distinct, 0 left on queue, depth 2
actions (times enabled): Done=99 Evaluate=99
VERDICT: PASS
states: 201 generated, 101 distinct, 0 left on queue, depth 2
actions (times enabled): Done=100 Evaluate=100
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if b.done || b.total <= 0 || b.total > 1000000000000000 || value < b.current || value > b.total || b.width < 1 || b.width > 256 { return false; }` 改为 `    if b.done || b.total <= 0 || b.total > 1000000000000000 || value < b.current || value >= b.total || b.width < 1 || b.width > 256 { return false; }` 后，第 11 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
