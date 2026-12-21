# 饱和算术接口草案

建议导入名为 `num_saturate`。以下为讨论用伪签名，未承诺 K ABI。

```text
saturating_add(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturating_sub(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturating_mul(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturating_div(a: i64, b: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturating_neg(a: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturating_abs(a: i64, lo: i64, hi: i64, out: SatResult&) -> i64
clamp(val: i64, lo: i64, hi: i64, out: SatResult&) -> i64
saturate_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为饱和算术构造最小有效带精度的数值，调用 saturating_add。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
