# 有限域契约验证

- 实现提交 `a58f8cd91ea6995e9ea7c6fad03ee6faf4420810`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为UTF-8 分块校验，拒绝超长、代理项与越界标量。错误位置为首个非法序列起点。
- [独立判据及枚举](model.k) 生成 512 个观察值，期望为真的有 158 个，为假的有 354 个。
- 输入边界为单字节全部取值，双字节首字节全部取值搭配 0x80。
- 契约文件 SHA-256 为 `11dd3dedd25215941dd1e7b11e9c6192e580a01ff87b084d7bf7ee9dce40282e`。

## 结果

```text
states: 1023 generated, 512 distinct, 0 left on queue, depth 2
actions (times enabled): Done=511 Evaluate=511
VERDICT: PASS
states: 1025 generated, 513 distinct, 0 left on queue, depth 2
actions (times enabled): Done=512 Evaluate=512
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if c <= 127 {}` 改为 `            if c < 127 {}` 后，第 127 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
