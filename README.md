# riemann-cleanroom

用 Lean 4 研究黎曼猜想，记录每一步形式化推理所依赖的定义、定理和公理。

| 文件 | 已检查的内容 |
| --- | --- |
| `KernelCheck.lean` | 仅用 Lean 核心，对自然数归纳证明 `0 + n = n`。Lean 报告该定理没有公理依赖。 |
| `Riemann.lean` | 从 mathlib 导入 `RiemannHypothesis : Prop`，并将已有的平凡零点定理特化到 ζ(-2) = 0。该证明依赖 `propext`、`Classical.choice` 和 `Quot.sound`。 |

黎曼猜想本身仍是本工程的研究目标。

## 复现

安装 Lean 工具链管理器 elan 后，在仓库根目录运行以下命令。工具链固定为 Lean 4.19.0，mathlib 和传递依赖的版本记录在 `lake-manifest.json` 中。

```bash
lean KernelCheck.lean
lake exe cache get Mathlib.NumberTheory.LSeries.RiemannZeta
lake build
```
