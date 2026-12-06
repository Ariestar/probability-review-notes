# 工科概率论与数理统计（A）前三章复习笔记

作者：**wolllf**（GitHub：[@Ariestar](https://github.com/Ariestar)）

按武汉大学 2026 秋季学期课件整理的前三章复习笔记，共 55 页，Typst 排版。

- GitCafe：<https://git.cafe/ariestar/probability-review-notes>
- GitHub：<https://github.com/Ariestar/probability-review-notes>

## 内容

- **第一章 随机事件与概率**：样本空间、事件运算、频率、古典 / 几何概型、公理化、条件概率、全概率与贝叶斯、独立性。
- **第二章 随机变量及其分布**：分布函数、离散 / 连续分布、随机变量函数的分布、期望、方差、矩与分位数。
- **第三章 多维随机向量**：联合 / 边缘 / 条件分布、独立性、卷积、变量变换、多元正态、协方差与相关系数、条件期望、熵与互信息。
- 每章含：**重点分级、理解框、方法模板、例题全解、易错点、扩展联系**。
- 附录：常见分布总表、考前 30 分钟速记、公式速查、23 条高频易错点、复习路线。

## 编译

```bash
typst compile main.typ
```

依赖：Typst 0.15+；字体使用 Times New Roman / SimSun / Microsoft YaHei（Windows 自带）。

## 文件

| 文件 | 说明 |
|:--|:--|
| `main.typ` | 样式、封面、目录、总览、章节装配 |
| `ch1.typ` / `ch2.typ` / `ch3.typ` | 第一至三章正文 |
| `appendix.typ` | 分布总表、速记、公式、易错点 |
| `template.typ` | 定义 / 定理 / 例题 / 方法 / 理解 / 扩展等组件 |
| `main.pdf` | 编译产物 |

## 说明

课件中两处笔误已按正确值处理并在文中标注：2000/8 应为 250；Gamma 分布统一采用速率参数 β（尺度参数写法另注）。
