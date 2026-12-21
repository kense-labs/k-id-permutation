# 有限域契约验证

- 实现提交 `3d0ed32259666a1d178027a7985ab15c7bcef074`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为确定性无偏 Fisher-Yates 洗牌器，基于 SplitMix64 伪随机源原地置换序列，严格保持多重集合元素守恒与种子可复现。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 10 个，为假的有 6 个。
- 输入边界为长度 -1..9 与不同种子组合，验证空序列合法、越界拒绝、置换双射守恒与同种子确定性复现。
- 契约文件 SHA-256 为 `bdab4bd2ff612cb970fe047aca52b7382c3fd4c5015600ae529b4845b5ccfffa`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if n < 0 || n > 32` 改为 `if n < 1 || n > 32` 后，第 4 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
