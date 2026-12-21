# 无偏洗牌接口草案

建议导入名为 `id_permutation`。以下为讨论用伪签名，未承诺 K ABI。

```text
shuffle_items(buf: PermBuf&, n: i64, seed: u64) -> i64
is_valid_permutation(before: PermBuf&, after: PermBuf&, n: i64) -> bool
fill_identity(buf: PermBuf&, n: i64) -> i64
is_identity(buf: PermBuf&, n: i64) -> bool
reverse_items(buf: PermBuf&, n: i64) -> i64
next_permutation(buf: PermBuf&, n: i64) -> bool
permutation_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为无偏洗牌构造最小有效标识参数与数据源，调用 shuffle_items。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
