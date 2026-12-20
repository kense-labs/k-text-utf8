# k-text-utf8

K0021 · 增量校验 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UTF-8 分块校验，拒绝超长、代理项与越界标量。错误位置为首个非法序列起点。

## 架构与安装

公开接口与实现位于 [`text_utf8.k`](text_utf8.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_utf8;`：

```sh
k add kense-labs/k-text-utf8 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_utf8.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：单字节全部取值，双字节首字节全部取值搭配 0x80。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
