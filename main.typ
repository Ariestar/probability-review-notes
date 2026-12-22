// ============================================================
//  工科概率论与数理统计（A）七章复习笔记
//  编译：typst compile main.typ
// ============================================================

#set document(title: "工科概率论与数理统计（A）复习笔记", author: "wolllf (https://github.com/Ariestar)")
#set page(
  paper: "a4",
  margin: (x: 1.85cm, y: 2.0cm),
  numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [工科概率论与数理统计（A）· 复习笔记],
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
#set text(font: ("Times New Roman", "SimSun"), size: 10pt, lang: "zh", region: "cn")
#set par(
  justify: true,
  leading: 0.68em,
  spacing: 0.80em,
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
#show table: set text(size: 9pt)
#show table: set par(leading: 0.55em)

#import "template.typ": *

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(2.2cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 工科概率论与数理统计（A）]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 26pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[概率论与数理统计（A）复习笔记]
    #v(0.7em)
    #text(size: 13pt, fill: blue)[随机事件与概率 · 随机变量 · 多维随机向量 · 极限定理 · 抽样分布 · 参数估计 · 假设检验]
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
        本笔记按课件（2026 秋季学期，刘妍岩）第一至第七章整理，覆盖全部定义、定理、证明思路、例题与结论。
        章节编号按知识逻辑重排，与课件小节并非一一对应；每章附导航、重点分级、方法模板、理解与扩展、闭卷自测，书末附分布 / 区间估计 / 假设检验总表与公式速查。配套《习题精讲》与三套模拟卷使用。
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
#block(above: 1em, below: 0.8em)[
  #text(size: 20pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[如何使用本笔记：三册分工 × 四条路线]
  #v(0.25em)
  #line(length: 100%, stroke: 1.2pt + navy)
]

#table(
  columns: (1.15fr, 1.25fr, 2.55fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([册子], [定位], [什么时候用]),
  [本册 `main.pdf`], [概念机制 + 方法套路 + 代表例题 + 速查], [系统复习、理解“为什么”、查公式 / 总表、看章末速记],
  [`习题精讲.pdf`], [35 道闭卷自测答案 + 第九 / 十周作业 7 题精讲], [每章读完做自测；作业题不会时按索引查思路],
  [`模拟考题` 三套], [前三章、后四章、第七章各 A/B 卷与随堂练], [考前限时模拟、按题型套路查漏补缺],
)

#method("四条复习路线（按剩余时间选）")[
  + #strong[只剩 15 分钟]：读「总览：七章一张图」→ 每章章末「题型对照 / 考前必背」→ 附录「高频易错点清单」→ 「必背公式卡」。只求唤醒框架与红线，不碰证明。
  + #strong[有 2 小时]：每章「本章导航」→ 黄高亮结论 → 方法框 → 1 道代表例题；跳过 `扩展` 与大段推导。目标是能说出每章“核心问题 + 三条主线”。
  + #strong[有半天]：按章通读正文；每读完一章，立刻闭卷做章末「5 题自测」，再对《习题精讲》答案；错题回到对应方法框重做。
  + #strong[考前 30 分钟]：附录「考前 30 分钟速记」→「公式速查」→「高频易错点清单」；只背黄色高亮和红色条件。
]

#note("效率最高的读法：先问题，后结论，再推导")[
  #strong[每节先看三样]：黄色高亮（必背结论）、红色加粗（易错 / 条件）、方法框（看到题怎么做）。
  然后遮住解答做例题；最后才看证明与扩展。#hl[不要从第一页线性读到最后一页]——先建立“题型 → 方法”的索引，再用例题补齐细节。
  自测题答不出，不要立刻翻答案：先定位到对应章节的方法框，尝试复述步骤，再看提示。
]

#method("做题四步（全书通用）")[
  + #strong[识别模型]：古典 / 几何 / 条件 / 全概率 / 独立性 / 卷积 / 变换 / 极限定理 / 抽样分布 / 矩估计 / MLE / C-R / 区间估计 / 假设检验。
  + #strong[写清条件]：样本空间、事件、独立性、分布类型、参数范围、单双侧、方差已知还是未知。
  + #strong[套模板]：见各章“方法”框与章末“题型对照”表；先写公式再代数字。
  + #strong[验算]：概率和为 1、密度积分为 1、期望 / 方差非负；$z$ / $t$ / $chi^2$ / $F$ 的自由度和分位数方向；检验结论与置信区间是否一致。
]

#note("页码索引（本版）")[
  章首：第 1–7 章分别在 p.6 / 20 / 36 / 50 / 59 / 68 / 88；
  章末闭卷自测：p.19 / 35 / 49 / 58 / 67 / 87 / 100；
  附录总表从 p.101 开始；公式速查、易错清单与考前速记在附录后半。
]


#pagebreak()
#block(above: 1em, below: 1em)[
  #text(size: 20pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[总览：七章一张图]
  #v(0.3em)
  #line(length: 100%, stroke: 1.2pt + navy)
]

#table(
  columns: (0.75fr, 1.0fr, 1.75fr, 1.75fr),
  align: (left, left, left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([层次], [对象], [描述工具], [核心问题]),
  [概率空间], [$Omega, cal(F), P$], [公理、古典 / 几何概型], [事件概率、条件概率、独立性],
  [一维], [$X$], [分布函数 $F$；分布律 $p_k$；密度 $f$], [分布、函数的分布、期望与方差],
  [多维], [$(X,Y)$], [联合 / 边缘 / 条件分布], [相依结构、卷积、协方差与相关系数],
  [极限理论], [$X_n, overline(X)_n$], [依概率 / 依分布收敛、Chebyshev、CLT], [频率稳定性、样本均值的渐近分布],
  [数理统计], [样本 $X_1,dots,X_n$], [统计量、三大分布、抽样定理], [用样本推断总体],
  [参数估计], [$hat(theta), [hat(theta)_1,hat(theta)_2]$], [矩估计、MLE、C-R、枢轴量], [估计参数并给出置信区间],
  [假设检验], [$H_0,H_1,W,p$], [两类错误、功效、Neyman–Pearson、Z / t / χ² / F 检验], [判断总体断言是否成立],
)

#method("七章主线（所有题都挂在上面）")[
  + #strong[分布链]：$F(x) -> p_k$（离散）或 $f(x)$（连续）；再往后是函数的分布（列表 / CDF / 微分 / 卷积 / 变换）。
  + #strong[数字特征链]：$op("E") -> op("Var") -> op("Cov") -> rho$；核心工具是线性性、独立乘积、方差分解。
  + #strong[条件链]：$P(B mid A) ->$ 乘法公式 $->$ 全概率 $->$ 贝叶斯 $->$ 条件分布 / 条件期望。
  + #strong[极限链]：大数定律 $->$ 中心极限定理 $->$ 统计量的渐近分布；回答“频率为什么稳定、误差近似什么形状”。
  + #strong[抽样链]：正态总体样本 $->$ $overline(X),S^2$ $->$ $chi^2,t,F$ 分布 $->$ 抽样定理。
  + #strong[估计链]：矩估计 / MLE $->$ 无偏 / 有效 / 相合 / MSE $->$ C-R 下界 $->$ 枢轴量区间估计。
  + #strong[检验链]：原假设 / 备择假设 $->$ 检验统计量与拒绝域 $->$ 两类错误与功效 $->$ $p$ 值 $->$ 正态总体 $Z/t/chi^2/F$ 检验。
]

#exam("重点分级说明")[
  #lvl("★★★") #strong[必考]：古典 / 几何概型、全概率与贝叶斯、独立性、五大离散分布、四大连续分布、随机变量函数的分布、卷积、二维连续型、协方差与相关系数；
  大数定律、中心极限定理、二项正态逼近、三大抽样分布、正态总体抽样定理、矩估计、极大似然估计、C-R 不等式、单 / 双总体区间估计；假设检验的基本概念、两类错误、$p$ 值、单 / 双正态总体 $Z/t/chi^2/F$ 检验、成对 $t$ 检验。
  #lvl("★★") #strong[常考]：概率性质与连续性、泊松定理、Gamma 分布、极值分布、变量变换、条件分布、二元正态；
  三种收敛关系、Lyapunov / Lindeberg 条件、经验分布函数、次序统计量、渐近正态性、UMVUE、非正态大样本区间；Behrens–Fisher 近似、大样本一般参数检验。
  #lvl("★") #strong[理解即可]：$sigma$ 代数与 Borel 域、可列可加性、熵 / KL / 互信息、Newton–Raphson 迭代。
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
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
#include "appendix.typ"
