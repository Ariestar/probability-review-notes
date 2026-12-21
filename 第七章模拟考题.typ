#import "template.typ": *

#set page(paper: "a4", margin: (x: 1.9cm, y: 1.95cm), numbering: "1")
#set text(font: ("Times New Roman", "SimSun"), size: 10.3pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.75em, spacing: 0.92em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.8em)[
  #line(length: 100%, stroke: 1.2pt + navy)
  #v(0.3em)
  #text(size: 18pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[#it.body]
]
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))

#let qhead(n, score, body) = block(above: 0.8em, below: 0.4em)[
  #text(size: 11pt, weight: "bold", fill: navy)[第 #n 题（#score 分）]
  #h(0.6em)
  #body
]
#let answer(body) = block(
  width: 100%, breakable: true, above: 0.4em, below: 0.8em,
  fill: rgb("#F4F7FB"), stroke: (left: 3pt + blue), inset: (x: 0.9em, y: 0.5em), radius: (right: 3pt),
)[#text(weight: "bold", fill: blue)[解]#h(0.5em)#body]

#let drill(title, body) = block(
  width: 100%, breakable: true, above: 0.45em, below: 0.7em,
  fill: rgb("#F2F9F4"), stroke: (left: 3pt + green), inset: (x: 0.9em, y: 0.5em), radius: (right: 3pt),
)[#text(weight: "bold", fill: green, font: ("Microsoft YaHei", "SimHei"))[随堂练｜#title]#h(0.5em)#body]

#align(center)[
  #v(0.8cm)
  #text(size: 23pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[第七章 假设检验模拟考题]
  #v(0.5em)
  #text(size: 11.5pt, fill: blue)[显著性思想 · 两类错误 · Neyman–Pearson · Z / t / χ² / F 检验]
  #v(0.3em)
  #text(size: 10.5pt, fill: blue)[附答案与评分要点]
  #v(0.4em)
  #text(size: 9.5pt, fill: rgb("#7A8699"))[wolllf · https://github.com/Ariestar]
]

#note("记号约定")[
  本卷全部使用#hl[上侧分位数]记号：$P(Z>u_alpha)=alpha$，$P(t(n)>t_alpha(n))=alpha$，$P(chi^2(n)>chi^2_alpha(n))=alpha$，$P(F>f_alpha(m,n))=alpha$。
  课件中的下侧分位数 $u_(1-alpha)$、$t_(1-alpha)(n)$ 与这里的 $u_alpha,t_alpha(n)$ 是同一个数（如 $u_(0.05)=u_(0.95)=1.645$）。
]

= 题型套路总结（不限于本卷）

#table(
  columns: (1.3fr, 1.35fr, 1.85fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题面信号], [模型 / 检验], [固定动作]),
  [单正态均值，$sigma$ 已知], [$Z$ 检验], [$Z=frac(overline(X)-mu_0,sigma_0\/sqrt(n))~N(0,1)$],
  [单正态均值，$sigma$ 未知], [$t$ 检验], [$T=frac(overline(X)-mu_0,S\/sqrt(n))~t(n-1)$],
  [单正态方差，$mu$ 已知], [$chi^2$ 检验], [$chi^2=frac(sum(X_i-mu_0)^2,sigma_0^2)~chi^2(n)$],
  [单正态方差，$mu$ 未知], [$chi^2$ 检验], [$chi^2=frac((n-1)S^2,sigma_0^2)~chi^2(n-1)$],
  [两正态均值差，方差已知], [$U$ 检验], [$U=frac(overline(X)-overline(Y)-mu_0,sqrt(sigma_1^2\/n+sigma_2^2\/m))$],
  [两正态均值差，方差未知相等], [合并 $t$ 检验], [$T_w=frac(overline(X)-overline(Y)-mu_0,S_w sqrt(1\/n+1\/m))~t(n+m-2)$],
  [成对数据 / 同一对象两次测量], [配对 $t$ 检验], [作差 $Z_i=X_i-Y_i$；$T_Z=frac(overline(Z),S_Z\/sqrt(n))~t(n-1)$],
  [两正态方差比], [$F$ 检验], [$F=S_1^2\/S_2^2~F(n-1,m-1)$；注意双侧 / 单侧],
  [大样本比例 / 一般参数], [渐近 $Z$ 检验], [用相合标准误；$n$ 大],
)

#method("假设检验六步")[
  + #strong[写假设]：明确 $H_0,H_1$（想证明的放 $H_1$），判断单侧 / 双侧，写 $alpha$。
  + #strong[选统计量]：看 $sigma$ 已知 / 未知、单总体 / 两总体 / 成对、均值 / 方差比。
  + #strong[定拒绝域]：右侧用 $alpha$ 上分位数，左侧用 $1-alpha$ 分位数（对称分布取负），双侧用 $alpha\/2$。
  + #strong[算观测值]：代入数据；$chi^2,F$ 注意自由度与分子分母顺序。
  + #strong[算 $p$ 值 / 比较]：$p<=alpha$ 等价于观测值落入拒绝域。
  + #strong[下结论]：拒绝 $H_0$ = 有显著证据支持 $H_1$；不拒绝 = 证据不足，不说“接受 / 证明 $H_0$”。
]

#drill("两类错误与功效")[
  设 $X_1,dots,X_16$ 来自 $N(mu,1)$，检验 $H_0:mu=0$ vs $H_1:mu>0$，拒绝域取 $W={overline(X)>0.5}$。
  求 $alpha$ 以及 $mu=1$ 时的功效与第二类错误概率。

  #text(fill: rgb("#7A8699"))[答案：$overline(X)~N(mu,1\/16)$，标准差 $1\/4$。
  $alpha=P_0(overline(X)>0.5)=P(Z>2)=0.0228$；
  $mu=1$ 时，$P_1(overline(X)>0.5)=P(Z>(0.5-1)\/(0.25))=P(Z>-2)=0.9772$，功效 $0.9772$，第二类错误 $beta=0.0228$。]
]

#drill("Z / t 检验怎么选")[
  总体 $X~N(mu,sigma^2)$，$n=16$，测得 $overline(x)=10.2$，$s=1.6$。检验 $H_0:mu=10$ vs $H_1:mu>10$（$alpha=0.05$）。

  #text(fill: rgb("#7A8699"))[答案：$sigma$ 未知用 $t(15)$：$t=frac(10.2-10,1.6\/4)=0.5$；$t_(0.05)(15)=1.753$，$0.5<1.753$，不拒绝 $H_0$。]
]

= 模拟卷（100 分）

#qhead(1, 15)[
  设 $X_1,dots,X_16$ 来自 $N(mu,1)$，检验
  $ H_0: mu=0 quad "vs" quad H_1: mu>0, $
  拒绝域取 $W={overline(X)>0.5}$。
  (1) 求犯第一类错误的概率 $alpha$；
  (2) 求 $mu=1$ 时检验的功效与犯第二类错误的概率 $beta$；
  (3) 若把拒绝域改为 $W={overline(X)>0.4}$，$alpha$ 和 $mu=1$ 时的 $beta$ 如何变化？说明原因。
]

#qhead(2, 15)[
  设总体 $X~N(mu,sigma^2)$，$sigma^2$ 未知。抽取 $n=16$ 个样本，算得 $overline(x)=10.2$，$s=1.6$。检验
  $ H_0: mu=10 quad "vs" quad H_1: mu>10, quad alpha=0.05. $
  已知 $t_(0.05)(15)=1.753$。
  (1) 写出检验统计量及其在 $H_0$ 下的分布；
  (2) 求检验统计量观测值并作出结论；
  (3) 该检验能否用 $Z$ 统计量？为什么？
]

#qhead(3, 15)[
  设总体 $X~N(mu,sigma^2)$，$mu$ 未知。抽取 $n=16$ 个样本，算得 $s^2=6.25$。检验
  $ H_0: sigma^2=4 quad "vs" quad H_1: sigma^2>4, quad alpha=0.05. $
  已知 $chi^2_(0.05)(15)=24.996$。
  (1) 写出检验统计量及其在 $H_0$ 下的分布；
  (2) 求观测值并作出结论；
  (3) 若 $mu$ 已知，统计量和自由度应如何改？
]

#qhead(4, 20)[
  两正态总体 $X~N(mu_1,sigma^2)$，$Y~N(mu_2,sigma^2)$ 相互独立，方差相等但未知。从 $X$ 中取 $n_1=12$，从 $Y$ 中取 $n_2=10$，算得
  $ overline(x)_1=82, quad S_1^2=16; quad overline(x)_2=78, quad S_2^2=9. $
  检验 $H_0:mu_1=mu_2$ vs $H_1:mu_1 != mu_2$，$alpha=0.05$。已知 $t_(0.025)(20)=2.086$。
  (1) 求合并方差 $S_w^2$ 与检验统计量 $T_w$；
  (2) 写出拒绝域并下结论；
  (3) 若两总体方差不相等且样本不大，应如何处理？
]

#qhead(5, 15)[
  为比较两种测量方法，对 10 个样品分别用两种方法测量，得到成对数据。作差 $Z_i=X_i-Y_i$ 后算得
  $ overline(z)=1.2, quad S_Z=2.0, quad n=10. $
  检验 $H_0:mu_Z=0$ vs $H_1:mu_Z != 0$，$alpha=0.05$。已知 $t_(0.025)(9)=2.262$。
  (1) 写出检验统计量及 $H_0$ 下的分布；
  (2) 求观测值并下结论；
  (3) 为什么不能把这两组数据当作独立两样本做合并 $t$ 检验？
]

#qhead(6, 10)[
  两正态总体 $X~N(mu_1,sigma_1^2)$，$Y~N(mu_2,sigma_2^2)$ 独立，$mu_1,mu_2$ 未知，样本量 $n_1=15$，$n_2=12$，样本方差 $S_1^2=4.8$，$S_2^2=2.0$。
  检验 $H_0:sigma_1^2=sigma_2^2$ vs $H_1:sigma_1^2>sigma_2^2$，$alpha=0.05$。已知 $f_(0.05)(14,11)=2.739$。
  (1) 求 $F$ 统计量观测值；
  (2) 写出拒绝域并下结论。
]

#qhead(7, 10)[
  某总体中具有某特征的比例为 $p$。抽取 $n=400$ 个样本，其中具有该特征的有 52 个，$hat(p)=0.13$。
  检验 $H_0:p=0.10$ vs $H_1:p != 0.10$，$alpha=0.05$，$u_(0.025)=1.96$。
  (1) 写出大样本检验统计量；
  (2) 计算观测值并下结论。
]

#pagebreak()
== 答案与评分要点

#answer[
  #strong[1.] $overline(X)~N(mu,1\/16)$，标准差 $1\/4$。
  (1) $alpha=P_0(overline(X)>0.5)=P(Z>frac(0.5,0.25))=P(Z>2)=0.0228$。
  (2) $mu=1$ 时，$P_1(overline(X)>0.5)=P(Z>frac(0.5-1,0.25))=P(Z>-2)=0.9772$，即功效 $0.9772$；$beta=1-0.9772=0.0228$。
  (3) 拒绝域从 $0.5$ 改为 $0.4$ 后，拒绝域变大：$alpha$ 增大（$P(Z>1.6)=0.0548$），$mu=1$ 时功效增大、$beta$ 减小（$beta=P(Z<(0.4-1)\/0.25)=Phi(-2.4)=0.0082$）。说明固定样本量下 $alpha$ 与 $beta$ 不能同时减小。
  #emph[评分：每问 5 分；第 (3) 问必须说明“此消彼长”。]
]

#answer[
  #strong[2.] (1) $T=frac(overline(X)-10,S\/sqrt(16))$；$H_0$ 成立时 $T~t(15)$。
  (2) $t=frac(10.2-10,1.6\/4)=frac(0.2,0.4)=0.5$。拒绝域 $T>t_(0.05)(15)=1.753$；因为 $0.5<1.753$，不拒绝 $H_0$，没有显著证据认为 $mu>10$。
  (3) 不能。$sigma^2$ 未知，用样本标准差 $S$ 代替后统计量服从 $t(n-1)$，不是标准正态；只有 $sigma$ 已知才用 $Z$。
  #emph[评分：统计量 5 分；计算与结论 5 分；理由 5 分。]
]

#answer[
  #strong[3.] (1) $mu$ 未知，取 $chi^2=frac((n-1)S^2,sigma_0^2)=frac(15S^2,4)$；$H_0$ 下 $chi^2~chi^2(15)$。
  (2) $chi^2=frac(15 times 6.25,4)=23.4375$。拒绝域 $chi^2>chi^2_(0.05)(15)=24.996$；因为 $23.4375<24.996$，不拒绝 $H_0$，没有显著证据认为方差大于 4。
  (3) 若 $mu$ 已知，用 $chi^2=frac(sum(X_i-mu)^2,sigma_0^2)$，自由度为 $n=16$。
  #emph[评分：(1) 5 分；(2) 5 分；(3) 5 分。]
]

#answer[
  #strong[4.] (1)
  $ S_w^2=frac((12-1) times 16+(10-1) times 9,12+10-2)=frac(176+81,20)=frac(257,20)=12.85. $
  $ S_w approx 3.585, quad sqrt(frac(1,12)+frac(1,10)) approx 0.4282. $
  $ T_w=frac(82-78,3.585 times 0.4282) approx frac(4,1.535) approx 2.606. $
  (2) 拒绝域 $|T_w|>t_(0.025)(20)=2.086$；$2.606>2.086$，拒绝 $H_0$，认为两总体均值有显著差异。
  (3) 方差不相等且样本不大时，合并 $t$ 检验不适用（Behrens–Fisher 问题）；可用 Welch 近似 $t$（后续课程）；若 $n,m$ 都较大，可用
  $ hat(U)=frac(overline(X)-overline(Y),sqrt(S_1^2\/n+S_2^2\/m)) approx N(0,1). $
  #emph[评分：合并方差与统计量 10 分；结论 5 分；处理 5 分。]
]

#answer[
  #strong[5.] (1) $T_Z=frac(overline(Z),S_Z\/sqrt(n))$；$H_0:mu_Z=0$ 成立时 $T_Z~t(n-1)=t(9)$。
  (2) $T_Z=frac(sqrt(10) times 1.2,2.0)=frac(3.7947,2.0) approx 1.897$。拒绝域 $|T_Z|>t_(0.025)(9)=2.262$；$1.897<2.262$，不拒绝 $H_0$，没有显著证据认为两种测量方法有差异。
  (3) 同一对象的两种测量共享个体差异，不是相互独立的两组；配对作差可消去个体差异，自由度 $n-1=9$，而错误地当独立两样本会用 $2n-2$，且标准误估计不合理。
  #emph[评分：(1) 4 分；(2) 6 分；(3) 5 分。]
]

#answer[
  #strong[6.] (1) $F=frac(S_1^2,S_2^2)=frac(4.8,2.0)=2.4$；$H_0$ 下 $F~F(14,11)$。
  (2) 右侧拒绝域 $F>f_(0.05)(14,11)=2.739$；因为 $2.4<2.739$，不拒绝 $H_0$，没有显著证据认为 $sigma_1^2>sigma_2^2$。
  #emph[评分：统计量与分布 5 分；结论 5 分。]
]

#answer[
  #strong[7.] (1) 大样本下
  $ Z=frac(hat(p)-p_0,sqrt(p_0(1-p_0)\/n)) approx N(0,1). $
  (2)
  $ z=frac(0.13-0.10,sqrt(0.10 times 0.90\/400)) = frac(0.03,0.015)=2.0. $
  拒绝域 $|Z|>u_(0.025)=1.96$；$2.0>1.96$，拒绝 $H_0$，认为比例显著不同于 0.10。
  #emph[评分：统计量 5 分；计算与结论 5 分。]
]
