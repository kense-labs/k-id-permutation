# k-id-permutation

K0197 · 无偏洗牌 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

确定性无偏 Fisher-Yates 洗牌器，基于 SplitMix64 伪随机源原地置换序列，严格保持多重集合元素守恒与种子可复现。

## 架构与安装

根门面 [`id_permutation.k`](id_permutation.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_permutation;`：

```sh
k add kense-labs/k-id-permutation --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_permutation.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：长度 -1..9 与不同种子组合，验证空序列合法、越界拒绝、置换双射守恒与同种子确定性复现。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
