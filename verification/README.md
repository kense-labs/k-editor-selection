# 有限域契约验证

- 实现提交 `caabfcfe022cfbd60b2b0f82ef665b282e5e47d1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多光标选区规范化与重叠合并引擎，将主副选区按文档长度边界校验并合并相交区间，防止越界偏移。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 34 个，为假的有 14 个。
- 输入边界为文档长度、起止偏移与合并重叠选区组合共 48 组选区验证。
- 契约文件 SHA-256 为 `5ad048b51a61f92256e73e212e8dba3af1cb8669c88fdeec79ba944e51b557af`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if b_lo <= a_hi {` 改为 `    if false {` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
