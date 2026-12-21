#import "template.typ": *

#set page(paper: "a4", margin: (x: 1.85cm, y: 1.9cm), numbering: "1")
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.72em, spacing: 0.86em)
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
  #v(1cm)
  #text(size: 24pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[后三章模拟考题]
  #v(0.6em)
  #text(size: 12pt, fill: blue)[大数定律与中心极限定理 · 统计量及抽样分布 · 参数估计]
  #v(0.3em)
  #text(size: 11pt, fill: blue)[A / B 两卷 · 附答案与评分要点]
  #v(0.4em)
  #text(size: 9.5pt, fill: rgb("#7A8699"))[wolllf · https://github.com/Ariestar]
]

= 题型套路总结（不限于本卷）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  后三章题目先判断三件事：#key[是求极限/近似分布，还是求统计量分布，还是估计参数]；
  再看#key[总体是否正态]、#key[方差已知还是未知]、#key[样本量小还是大]。
  下面按“题面信号 → 模型 → 固定步骤 → 常见陷阱”整理；套路适用于所有同类题。
]

== 一张总决策表

#table(
  columns: (1.5fr, 1.2fr, 2.1fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题面信号], [对应模型], [第一动作]),
  [“频率稳定”“证明 $overline(X)_n ->p mu$”], [大数定律], [算 $op("E")overline(X)$、$op("Var")overline(X)$，用 Chebyshev],
  [“近似分布”“$n$ 很大”“至少多少”], [中心极限定理], [标准化；二项加 $±0.5$ 连续性修正],
  [“$B(n,p)$、$n p$ 大”], [二项正态逼近], [$S_n approx N(n p,n p q)$；注意 $n p,n q>=5$],
  [“正态平方和 / 样本方差”], [$chi^2$ 分布], [标准化后平方和；自由度 $n$ 或 $n-1$],
  [“$overline(X)$ 除 $S$”“小样本正态”], [$t$ 分布], [$frac(overline(X)-mu,S\/sqrt(n)) ~ t(n-1)$],
  [“两个方差比”“平方和之比”], [$F$ 分布], [各自除自由度；注意自由度顺序],
  [“求估计量”], [矩估计 / MLE], [矩估计：替换矩；MLE：写似然取对数],
  [“无偏、有效、相合、MSE”], [评价标准], [无偏算期望；有效比方差；相合看极限；$op("MSE")=op("Var")+op("Bias")^2$],
  [“Fisher 信息 / 方差下界”], [Cramér–Rao], [写 $ln f$，求得分，$I(theta)$，下界 $[g'(theta)]^2\/[n I(theta)]$],
  [“置信区间 / 置信水平”], [区间估计], [找枢轴量；$sigma$ 已知 $z$，未知 $t$；方差 $chi^2$；方差比 $F$],
)

== 大数定律与中心极限定理

#method("LLN / CLT 题：四步")[
  + #strong[识别和]：写成 $S_n=sum X_i$ 或 $overline(X)_n=frac(1,n)sum X_i$；确认独立（同分布或不同分布）。
  + #strong[算均值方差]：$op("E")S_n=sum mu_i$，$op("Var")S_n=sum sigma_i^2$。
  + #strong[选工具]：
    - 问“证明依概率收敛 / 求一个保证概率的界”→ Chebyshev；
    - 问“近似分布 / 近似概率 / 样本量”→ CLT；
    - 二项分布离散概率 → 加连续性修正。
  + #strong[标准化]：$Z=frac(S_n-op("E")S_n,sqrt(op("Var")S_n)) ->d N(0,1)$，查 $Phi$ 表。
]

#warn("三个高频坑")[
  + Chebyshev 给出的是#key[上界]（可能很松），CLT 给出的是#key[近似值]；题目问“用 Chebyshev 估计”就不能用 CLT 代替。
  + 二项分布 $P(S_n>=k)$ 用 $k-0.5$，$P(S_n<=k)$ 用 $k+0.5$；不要写反。
  + CLT 中标准差是 $sqrt(n)sigma$（或 $sqrt(n p q)$），不是 $n sigma$ 或 $n p q$。
]

#drill("LLN vs CLT：样本量")[
  设 $X_i$ iid，$op("E")X=mu$，$op("Var")X=4$。要使 $P(|overline(X)_n-mu|<0.5)>=0.95$：
  (1) 用 Chebyshev 不等式至少需要多少 $n$？
  (2) 用中心极限定理近似至少需要多少 $n$？

  #text(fill: rgb("#7A8699"))[答案：(1) $frac(sigma^2,n epsilon^2)<=0.05 => n >= frac(4,0.25 times 0.05)=320$；
  (2) $P(|Z|<frac(0.5 sqrt(n),2))>=0.95 => frac(0.5 sqrt(n),2)>=1.96 => n>=(7.84)^2 approx 61.5$，取 $n=62$。]
]

#drill("二项正态逼近 + 连续性修正")[
  设 $X ~ B(400,0.2)$，用正态分布近似 $P(X<=70)$。

  #text(fill: rgb("#7A8699"))[答案：$n p=80$，$sqrt(n p q)=sqrt(64)=8$；
  $P(X<=70) approx Phi(frac(70.5-80,8))=Phi(-1.1875) approx 0.117$。若漏掉 $+0.5$ 会得到 $Phi(-1.25)=0.106$。]
]

== 抽样分布与三大分布

#method("抽样分布识别：看零件")[
  + #strong[$chi^2$]：标准正态平方和；正态样本方差 $frac((n-1)S^2,sigma^2)~chi^2(n-1)$。
  + #strong[$t$]：$frac(N(0,1),sqrt(chi^2(n)\/n))$，分子分母独立；$frac(overline(X)-mu,S\/sqrt(n))~t(n-1)$。
  + #strong[$F$]：两个独立 $chi^2$ 各除自由度之比；$frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2)~F(n_1-1,n_2-1)$。
  + #strong[先标准化]：$X_i~N(mu,sigma^2)$ 时，先把 $frac(X_i-mu,sigma)$ 变成 $N(0,1)$，再平方、求和、作比。
]

#drill("识别统计量分布")[
  设 $X_1,dots,X_9$ 是来自 $N(mu,sigma^2)$ 的样本，$overline(X)$ 与 $S^2$ 分别为样本均值与样本方差。写出下列统计量的分布：
  (1) $frac(overline(X)-mu,sigma\/3)$；(2) $frac(8S^2,sigma^2)$；(3) $frac(overline(X)-mu,S\/3)$；(4) $frac(9(overline(X)-mu)^2,S^2)$。

  #text(fill: rgb("#7A8699"))[答案：(1) $N(0,1)$；(2) $chi^2(8)$；(3) $t(8)$；(4) 由 (3)，$T^2~F(1,8)$。]
]

== 点估计与评价

#method("矩估计 / MLE 的选择")[
  + #strong[矩估计]：题目出现“矩估计”或“用样本矩替换总体矩”；先算 $op("E")X$（必要时 $op("E")X^2$ 或 $op("Var")X$），把总体矩换成 $overline(X)$、$A_2$、$B_2$，再解参数。
  + #strong[MLE]：题目出现“最大似然 / MLE”；写 $L(theta)=product f(x_i;theta)$，取对数，求导令 0；遇到均匀分布要写示性函数、看边界；遇到离散参数用比值。
  + #strong[不变性]：$hat(g(theta))=g(hat(theta))$，求 $p(1-p)$、$e^{-lambda}$、$1\/lambda$ 等直接代入。
]

#method("评价估计量：无偏、有效、相合、MSE")[
  + #strong[无偏]：算 $op("E")hat(theta)$。常见结果：$op("E")overline(X)=mu$，$op("E")S^2=sigma^2$，$op("E")B_2=frac(n-1,n)sigma^2$。
  + #strong[有效]：在无偏估计中比 $op("Var")$；也可算 C-R 下界。
  + #strong[相合]：证明 $hat(theta)->p theta$；常用“偏差 $->0$ 且方差 $->0$”。
  + #strong[MSE]：$op("MSE")=op("Var")+op("Bias")^2$；无偏不是唯一标准。
]

#drill("矩估计：E(X) 与参数无关")[
  设 $P(X=1)=P(X=-1)=theta$，$P(X=0)=1-2theta$，$0<theta<1\/2$。给定样本 $X_1,dots,X_n$，求 $theta$ 的矩估计。

  #text(fill: rgb("#7A8699"))[答案：$op("E")X=0$ 与 $theta$ 无关，改用二阶矩 $op("E")X^2=2theta$；
  $hat(theta)=frac(1,2n)sum X_i^2=frac("非零个数",2n)$。]
]

#drill("MLE：几何分布")[
  设 $X_1,dots,X_n$ 来自几何分布 $P(X=k)=p(1-p)^(k-1)$，$k=1,2,dots$。求 $p$ 的 MLE。

  #text(fill: rgb("#7A8699"))[答案：$L(p)=p^n(1-p)^(sum x_i-n)$，$dot(l)(p)=frac(n,p)-frac(sum x_i-n,1-p)=0$，得 $hat(p)=frac(n,sum x_i)=1\/overline(X)$。]
]

#drill("无偏 vs 相合")[
  设 $X_1,dots,X_n$ iid，$op("E")X=mu$，$op("Var")X=sigma^2$。比较 $hat(mu)_1=X_1$ 与 $hat(mu)_2=overline(X)$ 的无偏性、有效性、相合性。

  #text(fill: rgb("#7A8699"))[答案：两者都无偏；$op("Var")(X_1)=sigma^2 > sigma^2\/n=op("Var")(overline(X))$，故 $overline(X)$ 更有效；$X_1$ 不相合，$overline(X)$ 相合（Chebyshev）。]
]

#drill("MSE：有偏也可能更好")[
  设 $X_1,dots,X_n$ iid $U(0,theta)$。比较 MLE $hat(theta)_1=X_((n))$ 与矩估计 $hat(theta)_2=2overline(X)$ 的 MSE。

  #text(fill: rgb("#7A8699"))[答案：$op("MSE")(hat(theta)_1)=frac(2theta^2,(n+1)(n+2))$，$op("MSE")(hat(theta)_2)=frac(theta^2,3n)$；
  $n=2$ 相等，$n>=3$ 时 MLE 的 MSE 更小。]
]

== Cramér–Rao 不等式与区间估计

#method("C-R 下界：四步")[
  + 写 $f(x;theta)$，取 $ln f$；
  + 求得分 $frac(partial ln f,partial theta)$；
  + 求 Fisher 信息 $I(theta)=op("E")[("得分")^2]=-op("E")[frac(partial^2 ln f,partial theta^2)]$；
  + 写下界 $frac([g'(theta)]^2,n I(theta))$，与无偏估计的方差比较；相等则为有效估计。
]

#method("区间估计：枢轴量四步")[
  + #strong[定场景]：单总体还是两总体？均值还是方差？$sigma$ 已知还是未知？
  + #strong[找枢轴量]：$z$（$sigma$ 已知）、$t(n-1)$（$sigma$ 未知）、$chi^2(n-1)$（方差）、$F$（方差比）。
  + #strong[取分位数]：双侧取 $alpha\/2$；注意 $chi^2$、$F$ 区间两端除以哪个分位数。
  + #strong[反解并解释]：得到 $[hat(theta)_1,hat(theta)_2]$；置信水平 $1-alpha$ 是“重复抽样覆盖概率”，不是固定区间的概率。
]

#drill("C-R：Bernoulli")[
  设 $X_1,dots,X_n$ 来自 $B(1,p)$。求 Fisher 信息 $I(p)$ 与 $p$ 的无偏估计方差下界，并验证 $overline(X)$ 是否有效。

  #text(fill: rgb("#7A8699"))[答案：$I(p)=frac(1,p(1-p))$；下界 $frac(p(1-p),n)$；$op("Var")overline(X)=frac(p(1-p),n)$，故 $overline(X)$ 有效（也是 UMVUE）。]
]

#drill("单正态均值区间")[
  设 $X_1,dots,X_25$ 来自 $N(mu,sigma^2)$，测得 $overline(x)=10$，$s=2$。求 $mu$ 的 95% 置信区间。

  #text(fill: rgb("#7A8699"))[答案：$sigma$ 未知用 $t(24)$，$t_(0.025)(24)=2.064$；
  区间 $10 +- 2.064 times frac(2,5)=10 +- 0.8256=[9.174,10.826]$。]
]

== 最后 60 秒检查清单

#block(fill: rgb("#FBF6EC"), stroke: 0.5pt + rgb("#E3C99A"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 大数定律：$overline(X)_n ->p mu$；Chebyshev 需方差，Khinchin 只需期望。
  + CLT：$frac(S_n-n mu,sqrt(n)sigma) ->d N(0,1)$；二项离散概率加 $±0.5$ 连续性修正。
  + 三大分布：$chi^2$ 平方和；$t$ 正态除以 $sqrt(chi^2\/n)$；$F$ 两个 $chi^2$ 之比；自由度别错。
  + 样本方差：$S^2$ 分母 $n-1$；$op("E")S^2=sigma^2$；$B_2=frac(n-1,n)S^2$。
  + 矩估计：$A_k ->p op("E")X^k$；$op("E")X$ 与参数无关时用二阶矩。
  + MLE：似然、对数、求导、边界 / 不唯一；不变性。
  + C-R：$I(theta)$、下界 $[g'(theta)]^2\/[n I(theta)]$；有效 ⇒ UMVUE，反之不一定。
  + 区间：$z$ / $t$ / $chi^2$ / $F$；单侧 95% 用 $z_(0.05)$，双侧 95% 用 $z_(0.025)$。
]

#pagebreak()
= A 卷（基础，100 分）

#qhead(1, 15)[
  设某事件 $A$ 在每次试验中发生的概率为 $p=0.3$，$n=100$ 次独立重复试验中 $A$ 发生的频率为 $f_n$。
  (1) 用 Chebyshev 不等式估计 $P(|f_n-0.3|>=0.05)$ 的上界；
  (2) 用中心极限定理近似 $P(|f_n-0.3|>=0.05)$，并与 (1) 比较。
]

#qhead(2, 15)[
  设 $X_1,dots,X_100$ 独立同分布，$op("E")X_i=10$，$op("Var")X_i=4$。记 $S_n=sum_(i=1)^100 X_i$。
  用中心极限定理近似：
  (1) $P(980<=S_n<=1020)$；
  (2) $P(S_n>1040)$。
]

#qhead(3, 20)[
  设 $X_1,dots,X_16$ 是来自 $N(mu,sigma^2)$ 的样本，$overline(X)$ 与 $S^2$ 分别为样本均值与样本方差。
  (1) 写出 $overline(X)$ 与 $S^2$ 的分布，并说明二者关系；
  (2) 求 $P(S^2\/sigma^2 <= 1.6664)$（已知 $chi^2_(0.05)(15)=24.996$）；
  (3) 写出 $frac(overline(X)-mu,S\/4)$ 的分布，并求 $P(frac(overline(X)-mu,S\/4)<=1.753)$（已知 $t_(0.05)(15)=1.753$）。
]

#qhead(4, 20)[
  设总体 $X$ 的密度为
  $ f(x;theta)=cases(theta x^(theta-1), & quad 0<x<1, 0, & quad "其他"), quad theta>0. $
  设 $X_1,dots,X_n$ 为样本。
  (1) 求 $theta$ 的矩估计 $hat(theta)_M$；
  (2) 求 $theta$ 的极大似然估计 $hat(theta)_("MLE")$；
  (3) 求 Fisher 信息 $I(theta)$ 与 $theta$ 的无偏估计的 C-R 下界；
  (4) $hat(theta)_("MLE")$ 是否为有效估计？说明理由。
]

#qhead(5, 15)[
  某种液体的浓度 $X ~ N(mu,sigma^2)$，独立测量 16 次得 $overline(x)=12.5$，$s=2.4$。已知
  $ t_(0.025)(15)=2.131, quad t_(0.05)(15)=1.753, $
  $ chi^2_(0.025)(15)=27.488, quad chi^2_(0.975)(15)=6.262. $
  (1) 求 $mu$ 的 95% 置信区间；
  (2) 求 $mu$ 的 95% 单侧置信上限；
  (3) 求 $sigma^2$ 的 95% 置信区间。
]

#qhead(6, 15)[
  两正态总体 $X ~ N(mu_1,sigma^2)$，$Y ~ N(mu_2,sigma^2)$ 相互独立，方差相等但未知。从 $X$ 中取 $n_1=10$，从 $Y$ 中取 $n_2=12$，算得
  $ overline(x)_1=24.5, quad S_1^2=9.0; quad overline(x)_2=21.2, quad S_2^2=7.0. $
  已知 $t_(0.025)(20)=2.086$，$f_(0.025)(9,11)=3.59$，$f_(0.975)(9,11)=0.256$。
  (1) 求 $mu_1-mu_2$ 的 95% 置信区间；
  (2) 求 $sigma_1^2\/sigma_2^2$ 的 95% 置信区间。
]

#pagebreak()
== A 卷答案与评分要点

#answer[
  #strong[1.] $n_A~B(100,0.3)$，$f_n=n_A\/100$，$op("E")f_n=0.3$，$op("Var")f_n=frac(p q,n)=frac(0.21,100)=0.0021$。
  (1) 由 Chebyshev：
  $ P(|f_n-0.3|>=0.05) <= frac(0.0021,0.05^2)=frac(0.0021,0.0025)=0.84. $
  (2) 由 CLT，$f_n approx N(0.3,0.0021)$，标准差 $sqrt(0.0021) approx 0.04583$。
  $ P(|f_n-0.3|>=0.05) = P(|Z|>=frac(0.05,0.04583)) approx P(|Z|>=1.091) approx 0.275. $
  （若对整数 $n_A$ 加连续性修正，$P(n_A<=25 "或" n_A>=35) approx 0.326$；两种近似都说明 Chebyshev 上界 0.84 很松。）
  #emph[评分：Chebyshev 方差与代入 5 分；CLT 标准化 5 分；比较 5 分。]
]

#answer[
  #strong[2.] $op("E")S_n=100 times 10=1000$，$op("Var")S_n=100 times 4=400$，$sigma_(S_n)=20$。
  (1)
  $ P(980<=S_n<=1020) approx P(frac(980-1000,20)<=Z<=frac(1020-1000,20)) = P(-1<=Z<=1) approx 0.6826. $
  (2)
  $ P(S_n>1040) approx P(Z>frac(1040-1000,20)=2) = 1-Phi(2) approx 0.0228. $
  #emph[评分：均值方差 4 分；两问标准化各 4 分；数值 3 分。]
]

#answer[
  #strong[3.] (1) $overline(X) ~ N(mu,sigma^2\/16)$；$frac(15S^2,sigma^2) ~ chi^2(15)$；且 $overline(X)$ 与 $S^2$ 相互独立。
  (2) $P(S^2\/sigma^2 <= 1.6664) = P(frac(15S^2,sigma^2)<=15 times 1.6664=24.996) = 1-0.05=0.95$。
  (3) $frac(overline(X)-mu,S\/4) ~ t(15)$；$P(T<=1.753)=1-P(T>1.753)=1-0.05=0.95$。
  #emph[评分：分布每个 3 分；两概率各 3 分；独立性 2 分。]
]

#answer[
  #strong[4.] (1) $op("E")X=integral_0^1 x theta x^(theta-1) dif x=frac(theta,theta+1)$。令 $overline(X)=frac(theta,theta+1)$，解得
  $ hat(theta)_M = frac(overline(X),1-overline(X)). $
  (2) $L(theta)=theta^n product_(i=1)^n x_i^(theta-1)$，
  $ l(theta)=n ln theta+(theta-1)sum ln x_i, quad dot(l)(theta)=frac(n,theta)+sum ln x_i=0. $
  故
  $ hat(theta)_("MLE") = -frac(n,sum_(i=1)^n ln X_i). $
  (3) 令 $Y=-ln X$。由 $P(Y>y)=P(X<"e"^(-y))="e"^(-theta y)$，$Y~"Exp"(theta)$。
  $ ln f(X;theta)=ln theta+(theta-1)ln X, quad frac(partial ln f,partial theta)=frac(1,theta)+ln X. $
  $ I(theta)=op("Var")(ln X)=op("Var")(-ln X)=op("Var")(Y)=frac(1,theta^2). $
  故 $theta$ 的无偏估计的 C-R 下界为
  $ frac(1,n I(theta))=frac(theta^2,n). $
  (4) 不是。$hat(theta)_("MLE")=1\/overline(Y)$，而 $overline(Y)~Gamma(n,"速率" n theta)$，
  $ op("E")hat(theta)_("MLE")=frac(n theta,n-1) != theta $（有偏），且 $op("Var")hat(theta)_("MLE")=frac(n^2 theta^2,(n-1)^2(n-2))>frac(theta^2,n)$，故有限样本下不是有效估计；但它是相合、渐近有效的。
  #emph[评分：矩估计 5 分；MLE 5 分；信息与下界 5 分；有效性判断 5 分。]
]

#answer[
  #strong[5.] $n=16$，$overline(x)=12.5$，$s=2.4$，$s\/sqrt(n)=0.6$。
  (1) $sigma$ 未知，用 $t(15)$：
  $ 12.5 +- 2.131 times 0.6 = 12.5 +- 1.2786 = [11.221, 13.779]. $
  (2) 单侧上限用 $t_(0.05)(15)=1.753$：
  $ overline(mu) = 12.5+1.753 times 0.6 = 12.5+1.0518 = 13.552. $
  (3) $mu$ 未知，用 $chi^2(15)$：
  $ sigma^2 in [frac(15 times 2.4^2,27.488), frac(15 times 2.4^2,6.262)] = [frac(86.4,27.488), frac(86.4,6.262)] approx [3.143, 13.797]. $
  #emph[评分：每问 5 分；分位数方向错扣 3 分。]
]

#answer[
  #strong[6.] $n_1=10$，$n_2=12$，$n_1+n_2-2=20$。
  (1) 合并方差
  $ S_w^2=frac(9 times 9.0+11 times 7.0,20)=frac(81+77,20)=7.9, quad S_w approx 2.8107. $
  $ S_w sqrt(frac(1,10)+frac(1,12))=2.8107 times sqrt(0.18333) approx 1.2036. $
  误差限 $2.086 times 1.2036 approx 2.511$，均值差 $3.3$，故
  $ mu_1-mu_2 in [3.3-2.511, 3.3+2.511] = [0.789, 5.811]. $
  (2) $S_1^2\/S_2^2=9\/7 approx 1.2857$，
  $ frac(sigma_1^2,sigma_2^2) in [frac(1.2857,3.59), frac(1.2857,0.256)] approx [0.358, 5.022]. $
  #emph[评分：合并方差 5 分；均值差区间 5 分；方差比区间 5 分。]
]

#pagebreak()
= B 卷（提高，100 分）

#qhead(1, 15)[
  设 $X_1,dots,X_100$ 独立同分布，均服从 $U(-1,1)$。记 $overline(X)=frac(1,100)sum_(i=1)^100 X_i$。
  (1) 用 Chebyshev 不等式估计 $P(|overline(X)|>0.1)$ 的上界；
  (2) 用中心极限定理近似 $P(|overline(X)|>0.1)$。
]

#qhead(2, 15)[
  某车间有 200 个零件，每个零件不合格的概率为 0.05，各零件是否合格相互独立。设不合格品数为 $X$。
  用正态分布近似求 $P(X>=15)$（注意连续性修正）。
]

#qhead(3, 20)[
  设 $X_1,dots,X_10$ 与 $Y_1,dots,Y_8$ 分别是来自总体 $N(0,4)$ 的两个独立样本。令
  $ U = frac(frac(1,10)sum_(i=1)^10 X_i^2, frac(1,8)sum_(j=1)^8 Y_j^2). $
  (1) 求 $U$ 的分布；
  (2) 求 $op("E")U$；
  (3) 求 $V=frac(1,4)(sum_(i=1)^10 X_i^2+sum_(j=1)^8 Y_j^2)$ 的分布。
]

#qhead(4, 20)[
  设 $X_1,dots,X_n$ 独立同分布，均服从 $U(0,theta)$，$theta>0$。
  (1) 求 $theta$ 的矩估计 $hat(theta)_M$ 与极大似然估计 $hat(theta)_("MLE")$；
  (2) 说明 $hat(theta)_("MLE")$ 是否有偏，若不是无偏，给出无偏修正；
  (3) 比较 $hat(theta)_M$ 与 $hat(theta)_("MLE")$ 的均方误差（$n>=2$）。
]

#qhead(5, 15)[
  设 $X_1,dots,X_n$ 来自 Poisson 总体 $P(lambda)$。
  (1) 求 Fisher 信息 $I(lambda)$ 与 $lambda$ 的无偏估计方差下界；
  (2) 验证 $overline(X)$ 是 $lambda$ 的有效估计；
  (3) 求 $P(X=0)=e^(-lambda)$ 的 MLE；
  (4) 判断 $"e"^(-overline(X))$ 是否无偏（说明偏的方向即可）。
]

#qhead(6, 15)[
  某总体分布未知，但二阶矩存在。抽取容量 $n=100$ 的样本，算得 $overline(x)=48.2$，$s=12.5$。
  (1) 求总体均值 $mu$ 的近似 95% 置信区间；
  (2) 在 95% 置信水平下，为使误差限不超过 1.5，至少需要多大样本量（仍用 $s=12.5$ 估计 $sigma$）？
  (3) 若置信水平改为 90%，样本量至少多大？
]

#pagebreak()
== B 卷答案与评分要点

#answer[
  #strong[1.] $op("E")X_i=0$，$op("Var")X_i=frac((1-(-1))^2,12)=frac(1,3)$，故 $op("Var")overline(X)=frac(1,300)$。
  (1) Chebyshev：
  $ P(|overline(X)|>0.1) <= frac(1\/300,0.1^2)=frac(1,3) approx 0.333. $
  (2) CLT：$overline(X) approx N(0,1\/300)$，标准差 $1\/sqrt(300)$，
  $ P(|overline(X)|>0.1) approx P(|Z|>frac(0.1,1\/sqrt(300)))=P(|Z|>sqrt(3)) approx 2(1-Phi(1.732)) approx 0.083. $
  #emph[评分：方差 4 分；Chebyshev 5 分；CLT 6 分。]
]

#answer[
  #strong[2.] $X~B(200,0.05)$，$n p=10$，$n q=190$，$sqrt(n p q)=sqrt(9.5) approx 3.082$。
  加连续性修正：
  $ P(X>=15)=P(X>=14.5) approx 1-Phi(frac(14.5-10,3.082)) = 1-Phi(1.460) approx 1-0.9279=0.0721. $
  #emph[评分：$n p,n q$ 与标准差 5 分；连续性修正 5 分；数值 5 分。]
]

#answer[
  #strong[3.] $X_i\/2 ~ N(0,1)$，故 $sum X_i^2\/4 ~ chi^2(10)$；同理 $sum Y_j^2\/4 ~ chi^2(8)$，且相互独立。
  (1) $U = frac(frac(sum X_i^2,4)\/10, frac(sum Y_j^2,4)\/8) ~ F(10,8)$。
  (2) $op("E")U=frac(8,8-2)=frac(4,3)$。
  (3) $V=frac(1,4)(sum X_i^2+sum Y_j^2) = frac(sum X_i^2,4)+frac(sum Y_j^2,4) ~ chi^2(10+8)=chi^2(18)$（由 $chi^2$ 可加性）。
  #emph[评分：$chi^2$ 构造 6 分；$F$ 与自由度 5 分；期望 4 分；可加性 5 分。]
]

#answer[
  #strong[4.] (1) $op("E")X=theta\/2$，矩估计 $hat(theta)_M=2overline(X)$。
  MLE：$L(theta)=theta^(-n) bold(1)(max X_i<=theta)$，故 $hat(theta)_("MLE")=X_((n))=max X_i$。
  (2) $op("E")X_((n))=frac(n,n+1)theta != theta$，有偏；无偏修正
  $ hat(theta)^*=frac(n+1,n) X_((n)). $
  (3) $op("MSE")(hat(theta)_M)=frac(theta^2,3n)$；
  $ op("MSE")(hat(theta)_("MLE"))=frac(2theta^2,(n+1)(n+2)) $。
  $n=2$ 时两者相等；$n>=3$ 时 $frac(2,(n+1)(n+2))<frac(1,3n)$，故 MLE 的 MSE 更小（虽然有偏）。
  #emph[评分：矩估计与 MLE 各 5 分；偏差修正 4 分；MSE 比较 6 分。]
]

#answer[
  #strong[5.] (1) $ln f(X;lambda)=X ln lambda-lambda-ln(X!)$，$frac(partial ln f,partial lambda)=frac(X,lambda)-1$。
  $ I(lambda)=op("E")[(frac(X,lambda)-1)^2]=frac(op("Var")X,lambda^2)=frac(1,lambda). $
  下界为 $frac(lambda,n)$。
  (2) $overline(X)$ 无偏且 $op("Var")overline(X)=frac(lambda,n)$，达到下界，故为有效估计（也是 UMVUE）。
  (3) 由不变性，$hat(P(X=0))="e"^(-hat(lambda))="e"^(-overline(X))$。
  (4) 不是无偏。由 $op("E")overline(X)=lambda$ 与 $f(x)="e"^(-x)$ 为严格凸函数，Jensen 不等式给出
  $ op("E")"e"^(-overline(X)) > "e"^(-op("E")overline(X)) = "e"^(-lambda). $
  故 $"e"^(-overline(X))$ 偏大（渐近无偏）。
  #emph[评分：信息与下界 5 分；有效性 4 分；MLE 3 分；偏差方向 3 分。]
]

#answer[
  #strong[6.] 大样本非正态，用 CLT：$overline(X) approx N(mu,S^2\/n)$，$S\/sqrt(n)=12.5\/10=1.25$。
  (1) $z_(0.025)=1.96$，
  $ mu in [48.2-1.96 times 1.25, 48.2+1.96 times 1.25] = [48.2-2.45,48.2+2.45] = [45.75,50.65]. $
  (2) 要求 $1.96 times 12.5\/sqrt(n) <= 1.5$，
  $ sqrt(n) >= frac(1.96 times 12.5,1.5) approx 16.333, quad n >= 266.8, $
  取 $n=267$。
  (3) 90% 用 $z_(0.05)=1.645$：
  $ sqrt(n) >= frac(1.645 times 12.5,1.5) approx 13.708, quad n >= 187.9, $
  取 $n=188$。
  #emph[评分：近似区间 5 分；样本量 95% 5 分；90% 5 分。]
]
