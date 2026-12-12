# k-cli-progress

K 语言的进度显示库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

渲染固定宽度进度条，检查进度单调性和终态。总数限 10¹⁵ 以内，支持非交互时仅输出终态。

## 使用

```k
import cli_progress from "kense-labs/k-cli-progress@main";
```

[实际接口](cli_progress.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 9 的总数和进度交叉，检查失败不更改状态。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
