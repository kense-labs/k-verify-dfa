# 有限域契约验证

- 实现提交 `0baf4db16053f07f09eeaafd4c3ff02929810996`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为确定性有限自动机（DFA）执行引擎，校验状态/字母表边界与死状态迁移，跟踪接收态掩码。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 10 个，为假的有 14 个。
- 输入边界为3 状态 × 2 字符字母表与非法状态/符号共 32 组步进转移验证。
- 契约文件 SHA-256 为 `b588cb1f7b24c4814f00036df8daf02f5d69e9022c2f1cd79c8bca89cb4f42f8`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let accepted = verify_dfa_core::is_accept(accept_mask, nxt);` 改为 `    let accepted = verify_dfa_core::is_accept(accept_mask, state);` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
