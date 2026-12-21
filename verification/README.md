# 有限域契约验证

- 实现提交 `cd9e20f2a7984380a120c47e751c7300b98d0d83`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为多架构通用二进制（Fat/Universal Mach-O）切片选择器，校验 0xCAFEBABE 大端魔数并定位目标 CPU 架构且验证切片不越界。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 1 个，为假的有 11 个。
- 输入边界为魔数、目标 CPU 架构码与切片范围截断共 24 组架构选择验证。
- 契约文件 SHA-256 为 `6465ac1af91f9fb1e529021324fd5bfd19fd198c91839671c45823fb408e1e83`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if !binaryfmt_universal_core::fits(b.len, off, sz) {` 改为 `            if off < 0 {` 后，第 7 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
