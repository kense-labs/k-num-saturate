# k-num-saturate

K0179 · 饱和算术 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界饱和算术器，在指定闭区间 [lo, hi] 内执行防溢出饱和加法与减法，并准确报告是否触发钳制饱和。

## 架构与安装

根门面 [`num_saturate.k`](num_saturate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_saturate;`：

```sh
k add kense-labs/k-num-saturate --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_saturate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：区间 [-5, 5] 下枚举加数对 (-6..6) 及倒置区间，校验恰好到达上下界不误报饱和而越界精确钳制。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
