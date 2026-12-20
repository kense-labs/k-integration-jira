# 有限域契约验证

- 实现提交 `88cdef89c9575760a15d3e37f3b472ee6302154c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Jira 工单检索适配：严格校验 PROJ-123 工单键语法、处理 200/404/429 响应及限流可重试秒数。
- [独立判据及枚举](model.k) 生成 15 个观察值，期望为真的有 2 个，为假的有 13 个。
- 输入边界为合法与非法工单键（大小写/数字/连字符）及 200/404/429 响应码组合。
- 契约文件 SHA-256 为 `268537f3994cb3dfb36971b06dd61f6005020a8b882e61a50829886a1372589a`。

## 结果

```text
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `!integration_jira_core::valid_issue_key(key)` 改为 `integration_jira_core::valid_issue_key(key)` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
