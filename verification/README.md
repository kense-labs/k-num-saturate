# 有限域契约验证

- 实现提交 `f9e7bb3311b1536b60b4f1ad6a70f498f2779834`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界饱和算术器，在指定闭区间 [lo, hi] 内执行防溢出饱和加法与减法，并准确报告是否触发钳制饱和。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 14 个，为假的有 22 个。
- 输入边界为区间 [-5, 5] 下枚举加数对 (-6..6) 及倒置区间，校验恰好到达上下界不误报饱和而越界精确钳制。
- 契约文件 SHA-256 为 `9efea41732a2c304743195d3b20540a66f341a2b557a903aa49e4a81fa083551`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if raw > hi` 改为 `if raw >= hi` 后，第 22 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
