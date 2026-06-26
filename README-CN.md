# Mini Commutative & Homological Algebra（迷你交换代数与同调代数）

一套**从零开始的 Lean 4 实现**，涵盖大学层次的交换代数、同调代数与谱序列。每个子包对应 MIT 及其他顶尖大学课程，使用 Lean 4 证明助手和内核库从第一性原理构建交换代数与同调代数的基础。

## 子包

| 子包 | 主题 | 核心课程 |
|------|------|----------|
| [mini-commutative-algebra](mini-commutative-algebra/) | 诺特环、局部环、准素分解、戴德金整环 | MIT 18.705, Harvard Math 221 |
| [mini-homological-algebra](mini-homological-algebra/) | 链复形、同调、正合序列、蛇引理、三角范畴 | MIT 18.905, Cambridge Part III |
| [mini-derived-functor](mini-derived-functor/) | Tor、Ext、导出函子、预解、超同调 | MIT 18.905, Harvard Math 231a |
| [mini-projective-injective](mini-projective-injective/) | 投射/内射模、预解、整体维数 | MIT 18.705, Cambridge Part III |
| [mini-homological-dimensions](mini-homological-dimensions/) | 投射/内射/整体维数、有限维数、深度 | MIT 18.705, Oxford Part C |
| [mini-local-cohomology](mini-local-cohomology/) | 局部上同调、Grothendieck 消没定理、Matlis 对偶 | MIT 18.705, Harvard Math 221 |
| [mini-cohen-macaulay](mini-cohen-macaulay/) | Cohen-Macaulay 环、正则序列、级、完美性 | MIT 18.705, Cambridge Part III |
| [mini-spectral-sequence](mini-spectral-sequence/) | 谱序列、滤过、双复形、Grothendieck/Leray/Serre | MIT 18.906, Princeton MAT 570 |

## 设计理念

- **零外部依赖** -- 纯 Lean 4，仅导入内核模块及同级子包
- **自包含子包** -- 每个子包拥有独立的 `lakefile.lean`、Core/、Morphisms/、Constructions/、Theorems/
- **理论到代码的映射** -- 每个模块包含内联 `#eval` 示例和定理陈述

## 构建

```bash
cd mini-commutative-algebra
lake build
lake env lean --run Test/Smoke.lean
```

需要 **Lean 4** 和 **Lake**。

## 项目结构

```
5. mini-commutative-homological-algebra/
├── mini-commutative-algebra/      # 交换环、诺特环、准素分解
├── mini-homological-algebra/      # 链复形、同调、三角范畴
├── mini-derived-functor/          # Tor、Ext、导出函子、超同调
├── mini-projective-injective/     # 投射/内射模、整体维数
├── mini-homological-dimensions/   # 同调维数、深度、有限维数
├── mini-local-cohomology/         # 局部上同调、Grothendieck 消没、Matlis 对偶
├── mini-cohen-macaulay/           # Cohen-Macaulay 环、正则序列、完美性
└── mini-spectral-sequence/        # 谱序列、双复形、Serre/Leray
```

## 许可证

MIT
