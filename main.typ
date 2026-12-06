// ============================================================
//  工科概率论与数理统计（A）前三章复习笔记
//  编译：typst compile main.typ
// ============================================================

#set document(title: "工科概率论与数理统计（A）前三章复习笔记", author: "wolllf (https://github.com/Ariestar)")
#set page(
  paper: "a4",
  margin: (x: 2.05cm, y: 2.35cm),
  numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [工科概率论与数理统计（A）· 前三章复习笔记],
      [武汉大学 · 2026 秋],
    )
    v(-0.35em)
    line(length: 100%, stroke: 0.4pt + rgb("#C9D3E0"))
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#7A8699"))
    align(center)[#counter(page).display()]
  },
)
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(
  justify: true,
  leading: 0.78em,
  spacing: 1.02em,
  first-line-indent: (amount: 2em, all: false),
)
#set heading(numbering: (..n) => {
  let p = n.pos()
  if p.len() == 1 { none } else { numbering("1.1", ..p) }
})
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.6em, below: 0.9em)[
    #line(length: 100%, stroke: 1.2pt + rgb("#1F3864"))
    #v(0.35em)
    #text(size: 19pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))[#it.body]
  ]
}
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))
#show heading.where(level: 3): set text(size: 11pt, weight: "bold", fill: rgb("#2E5C8A"), font: ("Microsoft YaHei", "SimHei"))
#show outline.entry.where(level: 1): set text(weight: "bold", fill: rgb("#1F3864"))

#import "template.typ": *

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(2.2cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 工科概率论与数理统计（A）]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 28pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[前三章复习笔记]
    #v(0.7em)
    #text(size: 15pt, fill: blue)[随机事件与概率 · 随机变量及其分布 · 多维随机向量]
    #v(1.1em)
    #line(length: 70%, stroke: 1.5pt + navy)
  ]
  #v(2.2cm)
  #align(center)[
    #block(
      width: 82%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"),
      inset: 1.2em, radius: 4pt,
    )[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        本笔记按课件（2026 秋季学期，刘妍岩）第一至第三章整理，覆盖全部定义、定理、证明思路、例题与结论。
        章节编号按知识逻辑重排，与课件小节并非一一对应；每节末附“考点 / 易错”，书末附常见分布总表与公式速查。
      ]
    ]
  ]
  #v(5.2cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf  ·  GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

// ---------- 目录 ----------
#pagebreak()
#outline(title: [目 录], depth: 2, indent: auto)


#pagebreak()
#block(above: 1em, below: 1em)[
  #text(size: 20pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[总览：三章一张图]
  #v(0.3em)
  #line(length: 100%, stroke: 1.2pt + navy)
]

#table(
  columns: (0.9fr, 1.1fr, 1.5fr, 1.9fr),
  align: (left, left, left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([层次], [对象], [描述工具], [核心问题]),
  [概率空间], [$Omega, cal(F), P$], [公理、古典 / 几何概型], [事件发生的概率、条件概率、独立性],
  [一维], [$X$], [分布函数 $F$；分布律 $p_k$；密度 $f$], [分布、函数的分布、期望与方差],
  [多维], [$(X,Y)$], [联合 / 边缘 / 条件分布], [相依结构、和的分布、协方差与相关系数],
)

#method("三条主线（所有题都挂在上面）")[
  + #strong[分布链]：$F(x) -> p_k$（离散）或 $f(x)$（连续）；再往后是“函数的分布”（离散列表 / 连续 CDF / 微分法 / 卷积 / 变换）。
  + #strong[数字特征链]：$op("E") -> op("Var") -> op("Cov") -> rho$；核心工具是线性性、独立乘积、方差分解。
  + #strong[条件链]：$P(B mid A) ->$ 乘法公式 $->$ 全概率 $->$ 贝叶斯 $->$ 条件分布 / 条件期望。
]

#exam("重点分级说明")[
  #lvl("★★★") #strong[必考]：古典 / 几何概型、全概率与贝叶斯、独立性、五大离散分布、四大连续分布、随机变量函数的分布、卷积、二维连续型、协方差与相关系数。
  #lvl("★★") #strong[常考]：概率性质与连续性、泊松定理、Gamma 分布、极值分布、变量变换、条件分布、二元正态。
  #lvl("★") #strong[理解即可]：$sigma$ 代数与 Borel 域、可列可加性、熵 / KL / 互信息。
]

#note("标注约定")[
  #hl[黄色高亮]：必背结论 / 关键句；#key[红色加粗]：易错点 / 成立条件；#lvl("★★★")：必考，★★：常考，★：理解即可。
]

#method("做题四步")[
  + #strong[识别模型]：古典？几何？条件？全概率？独立性？卷积？变换？
  + #strong[写清条件]：样本空间、事件、独立性、分布类型、参数范围。
  + #strong[套模板]：见各章“方法”框与题型表。
  + #strong[验算]：概率和为 1、密度积分为 1、期望 / 方差非负、边界情形。
]

#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "appendix.typ"
