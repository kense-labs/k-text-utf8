# k-text-utf8

K 语言的增量校验库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

UTF-8 分块校验，拒绝超长、代理项与越界标量。错误位置为首个非法序列起点。

## 使用

```k
import text_utf8 from "kense-labs/k-text-utf8@main";
```

[实际接口](text_utf8.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为单字节全部取值，双字节首字节全部取值搭配 0x80。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
