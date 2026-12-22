#import "template.typ": *

= 第六章 参数估计

#chguide(
  [用样本估计未知参数：点估计、评价标准、C-R 下界与区间估计。],
  [矩估计 / MLE $->$ 无偏 / 有效 / 相合 / MSE $->$ Fisher 信息与 C-R $->$ 枢轴量法 $->$ 单 / 双总体区间],
  [必算：矩估计、MLE、区间估计；必证：无偏性、相合性、C-R；理解：渐近正态、UMVUE、大样本区间],
  [第五章抽样定理；求导、积分、极值],
  [点估计先矩后似然；评价四问；区间估计先找枢轴量再反解],
)

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：总体分布类型已知但含有未知参数 $theta$，如何用样本估计 $theta$？
    先学#hl[点估计]（矩估计、极大似然估计），再用#hl[无偏性、有效性、相合性、渐近正态性、均方误差]评价估计好坏；
    接着用 Fisher 信息与 Cramér–Rao 不等式寻找#hl[一致最小方差无偏估计（UMVUE）]的下界；
    最后学#hl[区间估计]（枢轴量法），给出正态总体均值、方差、两总体均值差与方差比的置信区间。
    核心提醒：#key[点估计是一个随机变量 / 观测值；区间估计是一个随机区间；置信水平不是“θ 落入某个固定区间的概率”]。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.75fr, 0.6fr, 2.05fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [参数估计概念], [★★], [点估计 / 区间估计、估计量 / 估计值],
    [无偏性、渐近无偏性], [★★★], [验证 $E hat(theta)=theta$；$S^2$ 的证明],
    [有效性、UMVUE], [★★★], [比较方差、定义判断],
    [相合性（一致性）], [★★★], [用 Chebyshev 或大数定律证明],
    [渐近正态性], [★★], [定义、$overline(X)$、MLE 渐近正态性],
    [均方误差 MSE], [★★], [$op("MSE")=op("Var")+op("Bias")^2$、偏差与方差权衡],
    [矩估计], [★★★], [替换原则、解方程、矩不存在],
    [极大似然估计], [★★★], [写似然、取对数、求导、边界情形],
    [Cramér–Rao 不等式], [★★★], [Fisher 信息、下界、UMVUE 判断],
    [区间估计概念], [★★], [置信水平、枢轴量、Neyman 准则],
    [单正态总体区间估计], [★★★], [$mu$（$sigma$ 已知 / 未知）、$sigma^2$],
    [两正态总体区间估计], [★★★], [$mu_1-mu_2$、$sigma_1^2\/sigma_2^2$],
    [非正态大样本区间], [★★], [CLT 近似、$z$ 区间],
  )
]

#insight("本章一句话")[
  #hl[估计就是“用样本猜参数”]，而评价估计好坏要回答四个问题：
  + 长期平均对不对？——#strong[无偏性]；
  + 波动小不小？——#strong[有效性 / MSE]；
  + 样本多了会不会越来越准？——#strong[相合性]；
  + 样本多了误差近似什么形状？——#strong[渐近正态性]。
  估计方法上：#hl[矩估计]用“样本矩 = 总体矩”，#hl[极大似然]用“让已观测数据出现概率最大”，#hl[区间估计]用“枢轴量把点估计变成区间”。
]

== 参数估计的基本概念

#defn("统计推断")[
  从样本得到总体信息的过程称为#strong[统计推断（statistical inference）]，包括#strong[估计]和#strong[假设检验]。
  本章考虑#strong[参数模型]：假设总体的分布类型已知（如 $N(mu,sigma^2)$、$B(1,p)$、$P(lambda)$、$"Exp"(lambda)$），但含有未知参数。
  目标：估计这些未知参数。
  与之相对，#strong[非参数模型]只假设总体是连续型、期望方差存在等，不对分布类型作具体假设。
]

#defn("点估计与区间估计")[
  + #strong[点估计（point estimation）]：用一个点或一个数（统计量）去猜测参数的值，记为 $hat(theta)(bold(X))$；
  + #strong[区间估计（interval estimation）]：用一个区间去猜测参数的值，并给出该区间包含真值的概率保证，例如“$theta$ 落在 $[a,b]$ 中的概率是 95%”。
]

#note("估计量与估计值")[
  一般情形，$theta$ 的点估计记为 $hat(theta)(bold(X))$。注意：
  + $hat(theta)(bold(X))$ 是#hl[统计量]（随机变量），称为#strong[估计量]；
  + 代入观测值 $bold(x)$ 后得到的 $hat(theta)(bold(x))$ 是#hl[一个具体的数]，称为#strong[估计值]。
  例如用样本均值 $overline(X)$ 估计总体均值 $mu=op("E")X$，用样本方差 $S^2$ 估计总体方差 $sigma^2=op("Var")X$，用频率估计概率。
  #key[“估计量无偏”说的是 $op("E")hat(theta)=theta$，不是对某个样本值成立。]
]

#example("常见参数的点估计")[
  #strong[题目]：写出常见总体参数（均值、方差、Bernoulli $p$、指数 $lambda$、均匀上界 $theta$）的点估计，并说明同一参数可以有多个估计量。

  + 总体 $X$ 的均值 $mu$：用 $overline(X)=frac(1,n)sum X_i$ 估计；
  + 总体 $X$ 的方差 $sigma^2$：用 $S^2=frac(1,n-1)sum (X_i-overline(X))^2$ 估计；
  + Bernoulli 总体 $B(1,p)$：用 $hat(p)=frac(1,n)sum X_i=overline(X)$ 估计；
  + 总体 $X ~ "Exp"(lambda)$：用 $hat(lambda)=1\/overline(X)$ 估计（后面由 MLE 得到）；
  + 均匀总体 $U(0,theta)$：用 $hat(theta)=2 overline(X)$（矩估计）或 $hat(theta)=X_((n))$（MLE）估计。
  同一个参数可以有多个估计量，如何比较优劣？这就是下一节“评价估计优良性的标准”。
]

== 评价估计量的标准

=== 无偏性

#defn("无偏估计与渐近无偏估计")[
  设 $bold(X)=(X_1,dots,X_n)$ 为来自总体 ${F_theta: theta in Theta}$ 的样本，$hat(theta)(bold(X))$ 为 $theta$ 的点估计。
  + 若
    $ op("E")[hat(theta)(bold(X))] = theta, quad forall theta in Theta, $
    则称 $hat(theta)$ 为 $theta$ 的#strong[无偏估计]；
  + 若
    $ lim_(n->oo) op("E")[hat(theta)(bold(X))] = theta, $
    则称 $hat(theta)$ 为 $theta$ 的#strong[渐近无偏估计]。
]

#example("无偏估计的例子")[
  #strong[题目]：验证样本均值 $overline(X)$ 是 $mu$ 的无偏估计、样本方差 $S^2$ 是 $sigma^2$ 的无偏估计。

  (a) $mu=op("E")X$：$overline(X)_n=frac(1,n)sum X_i$ 是 $mu$ 的无偏估计，因为 $op("E")overline(X)=mu$。
  (b) $sigma^2=op("Var")X$：$S^2=frac(1,n-1)sum (X_i-overline(X))^2$ 是 $sigma^2$ 的无偏估计。

  #strong[证明 (b)]：$S^2=frac(1,n-1)[sum X_i^2 - n overline(X)^2]$，因此
  $ op("E")S^2 = frac(1,n-1)[sum op("E")X_i^2 - n op("E")overline(X)^2]. $
  由 $op("E")X_i^2=sigma^2+mu^2$，且 $op("E")overline(X)^2=frac(sigma^2,n)+mu^2$，得
  $ op("E")S^2 = frac(1,n-1)[n(sigma^2+mu^2)-n(frac(sigma^2,n)+mu^2)] = frac(1,n-1)(n-1)sigma^2 = sigma^2. $
  证毕。
  #key[若样本方差定义成 $frac(1,n)sum(X_i-overline(X))^2=B_2$，则 $op("E")B_2=frac(n-1,n)sigma^2$，是有偏的；但它是渐近无偏的。]
]

#note("关于无偏性的四点说明")[
  + #strong[含义]：无偏表示无系统误差，可以大量重复使用；某个具体样本的估计值不一定等于真值。
  + #hl[无偏估计不唯一]：例如 $X_1$ 也是 $mu$ 的无偏估计，但它只用了一个样本，波动很大；所以还要看有效性。
  + #hl[有时无偏估计不存在]：例如 $X~B(n,p)$，$g(p)=p^(-1)$ 的无偏估计不存在。
    #strong[反证]：若存在 $T(X)$ 使 $op("E")_p T(X)=1\/p$ 对所有 $p in (0,1)$ 成立，则
    $ p sum_(k=0)^n T(k) C_n^k p^k (1-p)^(n-k) = 1. $
    左边是 $p$ 的多项式，常数项为 0；右边恒为 1。令 $p->0^+$ 取极限（或比较多项式系数）得矛盾，故不存在。
  + 无偏性是对#hl[估计量]的要求，不是对#hl[估计值]的要求；“$hat(theta)=2.3$ 是无偏的”这种说法没有意义。
]

=== 有效性

#defn("有效性与一致最小方差无偏估计（UMVUE）")[
  如果 $hat(theta)_1(bold(X))$ 和 $hat(theta)_2(bold(X))$ 分别为 $theta$ 的两个无偏估计，满足
  $ op("Var")[hat(theta)_1] <= op("Var")[hat(theta)_2], quad forall theta in Theta, $
  并且上述不等号至少对一个 $theta in Theta$ 成立，则称 $hat(theta)_1$ 比 $hat(theta)_2$ #strong[有效]。
  如果一个无偏估计比任何其他无偏估计都有效，则称它为#strong[一致最小方差无偏估计（uniformly minimum variance unbiased estimator, UMVUE）]。
]

#note("如何找 UMVUE？")[
  课件提出三个问题：
  + UMVUE 是否存在？
  + 如果存在，如何求？
  + 无偏估计的方差是否可以任意小？是否存在下界？
  第六章 6.5 节的 Cramér–Rao 不等式部分回答“下界”问题；更一般的 UMVUE 理论（充分完备统计量、Lehmann–Scheffé 定理）在后续数理统计课程中学习。
  #key[“有效”是在无偏估计之间比较方差；有效估计一定是 UMVUE，反之不一定（见 C-R 部分）。]
]

=== 相合性（一致性）

#defn("相合估计（一致估计）")[
  设 $hat(theta)(bold(X))$ 是 $theta$ 的一个估计。若当 $n->oo$ 时
  $ hat(theta) arrow.r.double^p theta, $
  即对任意 $epsilon>0$，
  $ lim_(n->oo) P(|hat(theta)-theta| >= epsilon)=0, $
  则称 $hat(theta)$ 是 $theta$ 的#strong[（弱）相合估计]（consistent estimator）。
  若 $hat(theta) ->^("a.s.") theta$，则称#strong[强相合估计]。
]

#note("相合性的充分条件")[
  若 $hat(theta)$ 满足
  $ op("Bias")(hat(theta)) = op("E")hat(theta)-theta -> 0, quad op("Var")(hat(theta)) -> 0, $
  则 $hat(theta) ->^p theta$。
  证明：由 MSE 分解，
  $ op("MSE")(hat(theta)) = op("Var")(hat(theta)) + [op("Bias")(hat(theta))]^2 -> 0. $
  再由 Markov / Chebyshev 不等式，$P(|hat(theta)-theta|>=epsilon) <= op("MSE")(hat(theta))\/epsilon^2 -> 0$。
  #key[渐近无偏 + 方差趋于 0 ⇒ 相合；但相合不要求无偏，也不要求方差有限。]
]

#example("相合但不是无偏的例子")[
  #strong[题目]：判断 $overline(X)$、$B_2$、$X_1$ 的无偏性与相合性，并说明无偏与相合不等价。

  $overline(X)$ 是 $mu$ 的无偏、相合估计（$op("Var")=sigma^2\/n->0$）。
  $B_2=frac(1,n)sum(X_i-overline(X))^2$ 是 $sigma^2$ 的有偏（但渐近无偏）估计，$op("E")B_2=frac(n-1,n)sigma^2->sigma^2$，且 $B_2->p sigma^2$，故相合。
  反之，$X_1$ 是 $mu$ 的无偏估计，但 $op("Var")(X_1)=sigma^2$ 不趋于 0，故#hl[无偏但不相合]；这说明无偏性与相合性是两个不同标准。
]

=== 渐近正态性

#defn("渐近正态估计")[
  设 $hat(theta)$ 是 $theta$ 的一个弱相合估计。若存在与样本大小有关、定义在参数空间上的函数 $A_n(theta)$ 和 $B_n(theta)>0$，使得
  $ frac(hat(theta)-A_n(theta), B_n(theta)) arrow.r.double^d N(0,1), $
  则称 $hat(theta)$ 是 $theta$ 的#strong[渐近正态估计]。
]

#note("样本均值的渐近正态性")[
  若 $X_i$ iid，$op("E")X=mu$，$op("Var")X=sigma^2$，由中心极限定理
  $ frac(overline(X)-mu, sigma\/sqrt(n)) arrow.r.double^d N(0,1). $
  故 $overline(X)$ 是 $mu$ 的渐近正态估计，$A_n(mu)=mu$，$B_n(mu)=sigma\/sqrt(n)$。
  （课件在标准化 $sigma=1$ 的约定下写 $B_n(mu)=1\/sqrt(n)$；一般情形应保留 $sigma$。）
  #key[渐近正态性刻画估计量的“大样本分布形状”，是构造大样本置信区间、假设检验的基础。]
]

=== 均方误差（MSE）

#defn("均方误差与偏差")[
  用 $hat(theta)(bold(X))$ 估计 $theta$，一个估计好坏的自然是误差 $|hat(theta)-theta|$；为消除随机性，取期望。
  为数学上方便，常用#strong[均方误差]：
  $ op("MSE")(hat(theta)) = op("E")[hat(theta)-theta]^2. $
  其中
  $ op("Bias")(hat(theta)) = op("E")hat(theta) - theta quad ("估计的偏差"). $
]

#thm("MSE 分解公式")[
  $ op("MSE")(hat(theta)) = op("Var")(hat(theta)) + [op("Bias")(hat(theta))]^2. $
]

#strong[证明]：写 $hat(theta)-theta = [hat(theta)-op("E")hat(theta)] + [op("E")hat(theta)-theta]$，交叉项期望为 0，故
$ op("E")[hat(theta)-theta]^2 = op("E")[hat(theta)-op("E")hat(theta)]^2 + [op("E")hat(theta)-theta]^2. $
证毕。

#note("MSE 视角")[
  + 一个好的估计应该均方误差小；
  + #hl[均方误差不要求估计一定是无偏的]；
  + 无偏估计只对应 $op("Bias")=0$，此时 $op("MSE")=op("Var")$；
  + 有时牺牲一点无偏性可以换来更小的方差，从而 MSE 更小（见下方均匀分布例子）。
]

#example("偏差与方差的权衡：U(0,θ) 的 MLE 与矩估计")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $U(0,theta)$。矩估计 $hat(theta)_("矩")=2overline(X)$ 无偏；MLE 为 $hat(theta)_("MLE")=X_((n))$，有偏。比较 MSE。

  #strong[解]：对矩估计：
  $ op("E")2overline(X)=theta, quad op("Var")(2overline(X))=4 frac(op("Var")X,n)=4 frac(theta^2\/12,n)=frac(theta^2,3n), $
  故 $op("MSE")_("矩")=frac(theta^2,3n)$。

  对 MLE：由 $F_X(x)=x\/theta$，$X_((n))$ 的密度为 $f(x)=n x^(n-1)\/theta^n$（$0<x<theta$），
  $ op("E")X_((n)) = frac(n,n+1)theta, quad op("E")X_((n))^2 = frac(n,n+2)theta^2, $
  $ op("Var")X_((n)) = frac(n,n+2)theta^2 - (frac(n,n+1)theta)^2 = frac(n theta^2,(n+1)^2(n+2)). $
  偏差 $op("Bias")=-theta\/(n+1)$，故
  $ op("MSE")_("MLE") = frac(n theta^2,(n+1)^2(n+2)) + frac(theta^2,(n+1)^2) = frac(2 theta^2,(n+1)(n+2)). $
  比较：$n=2$ 时两者都为 $theta^2\/6$；$n>=3$ 时
  $ frac(2,(n+1)(n+2)) < frac(1,3n), $
  即 MLE 虽然无偏性差，但 MSE 更小。
  也可以修正为无偏估计 $hat(theta)^*=frac(n+1,n)X_((n))$，其方差为 $theta^2\/(n(n+2))$，比 MLE 的 MSE 还小。
  #key[“无偏”不是唯一标准；比较估计时优先看 MSE 或具体损失函数。]
]

#method("评价估计量：五步检查")[
  + #strong[无偏]：算 $op("E")hat(theta)$，看是否等于 $theta$（对任意 $theta$）。
  + #strong[渐近无偏]：若有限样本有偏，看 $n->oo$ 时偏差是否趋于 0。
  + #strong[方差 / 有效性]：算 $op("Var")hat(theta)$，与同类无偏估计比较；或求 C-R 下界。
  + #strong[相合]：用偏差 + 方差趋于 0，或直接 $hat(theta)->p theta$。
  + #strong[MSE]：$op("MSE")=op("Var")+op("Bias")^2$，有偏估计之间也可比较。
]

== 矩估计

#defn("矩估计的基本思想")[
  矩估计由英国统计学家 K. Pearson 于 1894 年引入，理论依据是#hl[大数定律]。
  从辛钦大数定律知道，若总体 $X$ 的 $k$ 阶矩 $op("E")X^k < oo$，则样本 $k$ 阶矩
  $ A_k = frac(1,n) sum_(i=1)^n X_i^k arrow.r.double^p op("E")X^k. $
  这就启发我们用样本矩作为总体矩的估计（替换原则），由此得到的估计称为#strong[矩估计（moment estimation）]。
]

#defn("矩估计的一般定义")[
  设总体 $X$ 的分布族为 ${F(x;theta): theta in Theta}$，$theta=(theta_1,dots,theta_l)$ 是 $l$ 个未知参数。
  $g(theta)$ 是定义在参数空间上的函数，可以表示为总体矩的函数：
  $ g(theta) = G(alpha_1,dots,alpha_k; mu_1,dots,mu_k), $
  其中 $alpha_k=op("E")X^k$ 为总体 $k$ 阶原点矩，$mu_k=op("E")(X-op("E")X)^k$ 为总体 $k$ 阶中心矩。
  设 $A_j,B_j$ 分别为样本 $j$ 阶原点矩和中心矩，则
  $ hat(g)(bold(X)) = G(A_1,dots,A_k; B_1,dots,B_k) $
  称为 $g(theta)$ 的#strong[矩估计]。
]

#method("矩估计四步")[
  + #strong[数参数]：有几个未知参数，就准备几个方程（通常从一阶矩开始）。
  + #strong[写总体矩]：算 $op("E")X, op("E")X^2$ 或 $op("Var")X$，用未知参数表示。
  + #strong[替换]：把总体矩换成样本矩 $A_1,A_2,dots$（或 $overline(X),B_2$）。
  + #strong[解方程]：解出未知参数，检查是否落在参数空间；若 $op("E")X$ 与参数无关，改用二阶矩。
]

#example("一般总体的均值和方差")[
  #strong[题目]：设 $X_1,dots,X_n$ 是来自总体 $X$ 的样本，$op("E")X=mu$，$op("Var")X=sigma^2<oo$ 未知，求 $mu$ 与 $sigma^2$ 的矩估计。

  #strong[解]：令
  $ overline(X) = mu, quad B_2 = sigma^2 quad ("或" A_2 = mu^2+sigma^2). $
  解得
  $ hat(mu)=overline(X), quad hat(sigma)^2 = B_2 = frac(1,n) sum_(i=1)^n (X_i-overline(X))^2 = frac(n-1,n) S^2. $
  #key[方差 $sigma^2$ 的矩估计是 $frac(n-1,n)S^2$，不是 $S^2$；无偏估计是 $S^2$。]
]

#example("常见分布的矩估计")[
  #strong[题目]：求 Bernoulli、Poisson、指数、正态、几何、均匀总体的矩估计。

  + #strong[Bernoulli]：$X_i~B(1,p)$，$op("E")X=p$，故 $hat(p)=overline(X)=k\/n$（$k$ 为成功次数）。
  + #strong[Poisson]：$X_i~P(lambda)$，$op("E")X=lambda$，故 $hat(lambda)=overline(X)$。
  + #strong[指数]：$X_i~"Exp"(lambda)$，$op("E")X=1\/lambda$，故 $hat(lambda)=1\/overline(X)$。
  + #strong[正态]：$X_i~N(mu,sigma^2)$，$hat(mu)=overline(X)$，$hat(sigma)^2=frac(1,n)sum(X_i-overline(X))^2$。
  + #strong[几何]：$P(X=k)=p(1-p)^(k-1)$，$op("E")X=1\/p$，故 $hat(p)=1\/overline(X)$。
  + #strong[均匀]：$X_i~U(a,b)$，$op("E")X=(a+b)\/2$，$op("Var")X=(b-a)^2\/12$，矩估计为 $hat(a)=overline(X)-sqrt(3)sigma, hat(b)=overline(X)+sqrt(3)sigma$；对 $U(0,theta)$，$hat(theta)=2overline(X)$。
]

#example("均匀分布 U(θ₁,θ₂) 的矩估计")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $U(theta_1,theta_2)$，$theta_2>theta_1$。求 $theta_1,theta_2$ 的矩估计。

  #strong[解]：$op("E")X=frac(1,2)(theta_1+theta_2)$，$op("Var")X=frac((theta_2-theta_1)^2,12)$。令
  $ overline(X)=frac(1,2)(theta_1+theta_2), quad hat(sigma)^2 = frac(1,12)(theta_2-theta_1)^2, $
  其中 $hat(sigma)^2=frac(1,n)sum(X_i-overline(X))^2$。解得
  $ cases(
    hat(theta)_1 = overline(X) - sqrt(3) hat(sigma),
    hat(theta)_2 = overline(X) + sqrt(3) hat(sigma)
  ) quad ("或对称地交换符号"). $
  由于 $theta_2>theta_1$，应取 $hat(theta)_1=overline(X)-sqrt(3)hat(sigma)$，$hat(theta)_2=overline(X)+sqrt(3)hat(sigma)$。
  #key[矩估计不唯一：如果先用 $op("Var")X$ 的另一种表达式或先解出 $theta_1,theta_2$ 再替换，可能得到另一组；应检查参数约束。]
]

#example("相关系数 ρ 的矩估计")[
  #strong[题目]：设 $(X_i,Y_i)$ 是来自 $(X,Y)$ 的样本。总体相关系数
  $ rho = frac(op("Cov")(X,Y), sqrt(op("Var")X op("Var")Y)) = frac(op("E")(X Y)-op("E")X op("E")Y, sqrt(op("Var")X op("Var")Y)). $
  由替换原则，
  $ hat(rho) = frac(frac(1,n)sum(X_i-overline(X))(Y_i-overline(Y)), hat(sigma)_X hat(sigma)_Y) = frac(sum(X_i-overline(X))(Y_i-overline(Y)), sqrt(sum(X_i-overline(X))^2 sum(Y_i-overline(Y))^2)), $
  其中 $hat(sigma)_X^2=frac(1,n)sum(X_i-overline(X))^2$，$hat(sigma)_Y^2=frac(1,n)sum(Y_i-overline(Y))^2$。这正是样本相关系数 $r$。
]

#example("捕鱼问题（矩估计）")[
  #strong[题目]：为了估计湖中的鱼数 $N$，从湖中钓出 $M$ 条鱼做上记号后放回湖中，然后再从湖中同时钓出 $n$ 条鱼，结果其中有 $m$ 条标有记号。
  这里 $N$ 是未知参数，$M$ 及 $n$ 已知，如何估计 $N$？

  #strong[解]：定义
  $ X_i = cases(1 & quad "若被打捞的第" i "条鱼标有记号", 0 & quad "其他"), quad i=1,dots,n. $
  若视为无放回抽样，$X_i$ 不独立但同分布，且
  $ op("E")X_i = P("第" i "条有记号") = frac(M,N). $
  由矩估计（用样本比例估计期望）：
  $ hat(P) = frac(1,n) sum_(i=1)^n X_i = frac(m,n) = frac(M,N). $
  解出
  $ hat(N) = frac(M n, m). $
  #key[这就是“标记重捕法”：湖中鱼数约为“第一次标记数 × 第二次捕捞数 ÷ 第二次其中带标记数”。]
]

#example("E(X)=c 而参数无关时：用高阶矩")[
  #strong[题目]：设 $P(X=1)=P(X=-1)=theta$，$P(X=0)=1-2theta$，$0<theta<1\/2$。给定样本 $X_1,dots,X_n$，求 $theta$ 的矩估计。

  #strong[解]：$op("E")X = 1 dot theta + (-1)theta + 0 = 0$，与 $theta$ 无关，一阶矩方程无信息。改用二阶矩：
  $ op("E")X^2 = 1^2 theta + (-1)^2 theta + 0 = 2theta. $
  令 $A_2=frac(1,n)sum X_i^2 = 2theta$，得
  $ hat(theta) = frac(1,2n) sum_(i=1)^n X_i^2 = frac("样本中非零个数", 2n). $
  注意 $X_i^2$ 就是“$X_i != 0$”的示性变量，所以矩估计就是“非零比例的一半”。
  #key[矩估计遇到 $op("E")X$ 与参数无关时，不要卡住：继续用二阶或更高阶矩。]
]

#note("矩估计的优缺点")[
  #strong[优点]：直观、计算简单；特别适合估计均值和方差，不一定要知道总体的具体分布类型。
  #strong[缺点]：
  + 要求总体原点矩存在；若原点矩不存在（如 Cauchy 分布），就不能用矩估计；
  + 样本矩的表达式与总体分布函数 $F(x;theta)$ 无关，因此矩估计没有充分利用样本对参数 $theta$ 的信息；
  + 可能不唯一，可能超出参数空间，可能不满足约束。
]

== 极大似然估计

#defn("极大似然估计（MLE）")[
  极大似然估计（maximum likelihood estimate, 简称 MLE）最早由高斯提出，后来 Fisher 在 1912 年的一篇文章中重新提出并证明了一些性质。
  直观想法：一个随机试验若有若干个可能结果 $A,B,dots$，若在一次试验中结果 $A$ 出现，则认为试验条件对 $A$ 有利，也即 $A$ 出现的概率最大。
  依据是#strong[最大似然原理]：#hl[已经观测到的结果，应该是所有可能结果中发生概率最大的那个]。
]

#example("最大似然原理：选哪个箱子？")[
  #strong[题目]：假设有外形相同的两个箱子：甲箱有 99 个白球 1 个黑球，乙箱有 1 个白球 99 个黑球。
  现从中任选一个箱子，然后再从这个箱子中任取一球，结果取出的是白球。问这个球更有可能是从哪个箱子中取出的？

  #strong[解]：$P("白" mid "甲")=0.99$，$P("白" mid "乙")=0.01$。白球在甲箱中出现的概率大得多，故更可能取自甲箱。
  #key[最大似然的思想：比较“在哪个参数下，已观测结果出现的概率最大”。]
]

#defn("似然函数与 MLE")[
  设总体 $X$ 的概率密度（离散情形为分布律）为 $f(x;theta)$，其中 $theta=(theta_1,dots,theta_l)^T$ 为未知参数，参数空间 $Theta subset RR^l$。
  设 $X_1,dots,X_n$ 为样本，观测值为 $bold(x)=(x_1,dots,x_n)$。
  对固定观测值，$bold(x)$ 的联合概率密度（或分布律）作为 $theta$ 的函数
  $ L(theta) = L(theta;bold(x)) = product_(i=1)^n f(x_i;theta) $
  称为#strong[似然函数（likelihood function）]。
  若有统计量 $hat(theta)=hat(theta)(bold(X))$ 使
  $ L(hat(theta)) = max_(theta in Theta) L(theta), $
  则称 $hat(theta)$ 为 $theta$ 的#strong[极大似然估计（MLE）]。
]

#note("似然函数的写法")[
  + #strong[离散型总体]：$L(theta)=P(X_1=x_1,dots,X_n=x_n)=product_(i=1)^n P(X_i=x_i;theta)$；
  + #strong[连续型总体]：严格写是联合密度 $product f(x_i;theta)$；观测值处的概率是 $product f(x_i;theta) dif x_i$，其中 $dif x_i$ 与 $theta$ 无关，故极大化时可丢掉。
  + 似然函数是 $theta$ 的函数，#hl[观测值 $x_i$ 一旦给定就是常数]；“所见即所得”：观测到什么，就认为该样本出现的概率最大。
  + 若数据不完整（删失、截尾），似然函数要按实际观测机制写（见下面截尾实验例子）。
]

#method("求 MLE：五步")[
  + #strong[写似然]：$L(theta)=product_(i=1)^n f(x_i;theta)$（离散用分布律），注意样本取值范围对 $theta$ 的限制（示性函数）。
  + #strong[取对数]：$l(theta)=ln L(theta)=sum ln f(x_i;theta)$；$ln$ 单调增，极大值点相同。
  + #strong[求导列方程]：对每个参数求偏导，令
    $ frac(partial ln L(theta), partial theta_j)=0, quad j=1,dots,l. $
    记 $dot(l)(theta)=0$（得分方程）。
  + #strong[解方程]：解出 $hat(theta)$，并确认是最大值（二阶导或边界比较）。
  + #strong[查边界 / 非可微]：若似然在参数空间边界取最大、或示性函数导致不可导，必须直接比较（如均匀分布）。
]

#defn("MLE 的不变性")[
  若 $hat(theta)$ 是 $theta$ 的极大似然估计，$g(theta)$ 是 $theta$ 的函数，则 $g(theta)$ 的极大似然估计为
  $ hat(g)(theta) = g(hat(theta)). $
]
（严格说，对一一变换直接成立；对非一一变换，按“诱导似然”定义最大值也可得到 $g(hat(theta))$。课件用单射证明，考试直接用结论。）

#thm("MLE 不变性的证明（课件）")[
  设 $eta=g(theta)$ 是单射，值域 $U={g(theta):theta in Theta}$，反函数 $theta=g^(-1)(eta)$。
  若 $hat(theta)$ 是 $theta$ 的 MLE，则
  $ L(hat(theta)) = max_(theta in Theta) L(theta). $
  记 $hat(eta)=g(hat(theta))$，则 $hat(theta)=g^(-1)(hat eta)$，上式等价于
  $ L(g^(-1)(hat eta)) = max_(eta in U) L(g^(-1)(eta)). $
  因此 $hat eta=g(hat theta)$ 是 $eta=g(theta)$ 的 MLE。
]

#example("例 1：Bernoulli 总体")[
  #strong[题目]：设 $X_1,dots,X_n$ 来自 Bernoulli 总体 $B(1,p)$，求 $p$ 和 $p(1-p)$ 的极大似然估计。

  #strong[解]：$X_i in {0,1}$，$f(x_i;p)=p^(x_i)(1-p)^(1-x_i)$。似然函数
  $ L(p) = product_(i=1)^n p^(x_i)(1-p)^(1-x_i) = p^(sum x_i)(1-p)^(n-sum x_i). $
  对数似然
  $ l(p) = (sum x_i) ln p + (n-sum x_i) ln(1-p). $
  求导：
  $ dot(l)(p) = frac(sum x_i,p) - frac(n-sum x_i,1-p) = 0. $
  解得 $hat(p)=frac(1,n)sum x_i=overline(x)$。
  由不变性，$p(1-p)$ 的 MLE 为
  $ hat(g) = hat(p)(1-hat(p)) = overline(X)(1-overline(X)). $
  #key[$overline(X)(1-overline(X))$ 是有偏的（$op("E")overline(X)(1-overline(X))=frac(n-1,n)p(1-p)$），但它是相合的；无偏修正为 $frac(n,n-1)overline(X)(1-overline(X))$。]
]

#example("例 2：Poisson 总体")[
  #strong[题目]：设 $X_1,dots,X_n$ 来自 Poisson 总体 $P(lambda)$，求 $lambda$ 和 $"e"^(-lambda)$ 的 MLE。

  #strong[解]：样本似然
  $ L(lambda) = product_(i=1)^n frac(lambda^(x_i) "e"^(-lambda), x_i!) = frac(lambda^(sum x_i) "e"^(-n lambda), x_1! dots x_n!). $
  对数似然
  $ l(lambda) = (sum x_i) ln lambda - n lambda - ln(x_1! dots x_n!). $
  $ dot(l)(lambda) = frac(sum x_i,lambda) - n = 0 quad => quad hat(lambda)=frac(1,n)sum x_i=overline(x). $
  由不变性，$hat("e"^(-lambda))="e"^(-overline(X))$。
  #key[$hat(lambda)=overline(X)$ 无偏、相合；$hat("e"^(-lambda))$ 有偏但相合。]
]

#example("例 3：捕鱼问题（超几何 MLE）")[
  #strong[题目]：同矩估计中的捕鱼问题：湖中有 $N$ 条鱼，其中 $M$ 条有记号。第二次钓出 $n$ 条，其中有 $x$ 条有记号。求 $N$ 的 MLE。

  #strong[解]：第二次钓出的带记号鱼数 $X$ 服从超几何分布：
  $ P(X=x) = frac(C_M^x C_(N-M)^(n-x), C_N^n), $
  其中 $x$ 为整数，且 $max(0, n-(N-M)) <= x <= min(M,n)$。
  似然函数
  $ L(N) = frac(C_M^x C_(N-M)^(n-x), C_N^n). $
  直接对 $N$ 求导困难，用比值：
  $ A(N) = frac(L(N),L(N-1)) = frac(N-M,N) dot frac(N-n,(N-M)-(n-x)) = frac(N^2-(M+n)N+M n, N^2-(M+n)N+N x). $
  令 $A(N)=1$，得 $N x=M n$，即 $N=frac(M n,x)$。
  当 $N<frac(M n,x)$ 时，$A(N)>1$，即 $L(N)>L(N-1)$；当 $N>frac(M n,x)$ 时，$A(N)<1$，即 $L(N)<L(N-1)$。
  故 $L(N)$ 在 $frac(M n,x)$ 处达到最大，MLE 为
  $ hat(N) = floor(frac(M n,x)) quad ("取整"). $
  #key[离散参数 MLE 不能直接求导，要用比值 $L(N)\/L(N-1)$ 判断单调性。]
]

#example("例 4：均匀分布 U(0,θ) 的 MLE")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $U(0,theta)$，求 $theta$ 的 MLE，并讨论无偏性、相合性。

  #strong[解]：样本似然
  $ L(theta) = frac(1,theta^n) bold(1)(0 <= X_1,dots,X_n <= theta) = frac(1,theta^n) bold(1)(max_(1<=i<=n) X_i <= theta). $
  当 $theta < max X_i$ 时，$L(theta)=0$；当 $theta >= max X_i$ 时，$L(theta)=theta^(-n)$ 是 $theta$ 的严格减函数。因此最大值在边界
  $ hat(theta) = max_(1<=i<=n) X_i = X_((n)) $
  处取得。
  #key[MLE 不一定可导：示性函数把参数限制在 $theta >= X_((n))$，最大值在边界；不要直接对 $theta^{-n}$ 求导得 0。]
  无偏性：$op("E")hat(theta)=frac(n,n+1)theta != theta$，有偏；但 $hat(theta)->p theta$，相合。
  若要求无偏，可修正 $hat(theta)^*=frac(n+1,n)X_((n))$。
  MSE 比较见 6.2 节：MLE 的 MSE 为 $frac(2theta^2,(n+1)(n+2))$，矩估计 $2overline(X)$ 的 MSE 为 $frac(theta^2,3n)$，$n>=3$ 时 MLE 更优。
]

#example("例 5：均匀分布 U(θ,θ+1) 的 MLE 不唯一")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $U(theta,theta+1)$，$-oo<theta<+oo$。求 $theta$ 的 MLE。

  #strong[解]：似然
  $ L(theta) = bold(1)(theta <= X_((1)) <= X_((n)) <= theta+1). $
  只要 $theta <= X_((1))$ 且 $X_((n)) <= theta+1$，即
  $ X_((n))-1 <= theta <= X_((1)), $
  似然函数就达到最大值 1。因此
  $ hat(theta)_1=X_((1)), quad hat(theta)_2=X_((n))-1, quad hat(theta)_3=frac(1,2)(X_((1))+X_((n)))-frac(1,2) $
  都是 $theta$ 的 MLE；事实上对任意 $lambda in [0,1]$，
  $ hat(theta)_lambda = lambda X_((1)) + (1-lambda)(X_((n))-1) $
  都是 MLE。MLE 不唯一。
  #key[当似然函数在一个区间上恒为最大值时，MLE 不唯一；这通常发生在支撑集端点依赖参数的均匀分布中。]
]

#example("例 6：指数分布 Exp(λ) 的 MLE")[
  #strong[题目]：设 $X_1,dots,X_n$ 来自 $"Exp"(lambda)$（密度 $lambda "e"^(-lambda x)$，$x>0$），求 $lambda$ 的 MLE。

  #strong[解]：
  $ L(lambda) = product_(i=1)^n lambda "e"^(-lambda x_i) = lambda^n "e"^(-lambda sum x_i), quad lambda>0. $
  $ l(lambda) = n ln lambda - lambda sum_(i=1)^n x_i, quad dot(l)(lambda) = frac(n,lambda) - sum x_i = 0. $
  解得
  $ hat(lambda) = frac(n,sum x_i) = frac(1,overline(X)). $
  讨论：$op("E")hat(lambda) != lambda$（有偏，且 $op("E")1\/overline(X)$ 不一定有限？对指数样本，$overline(X)>0$，$op("E")1\/overline(X)=frac(n lambda,n-1)$，$n>1$ 时有限，偏大）；但 $hat(lambda)->p lambda$，相合。
  若关心的是平均寿命 $theta=1\/lambda$，由不变性 $hat(theta)=overline(X)$，它恰是无偏的。
  #key[参数化不同，MLE 的偏差性质不同：$hat(lambda)=1\/overline(X)$ 有偏，$hat(theta)=overline(X)$ 无偏。]
]

#example("例 7：几何分布")[
  #strong[题目]：设 $X_1,dots,X_n$ 来自几何分布 $P(X=k)=p(1-p)^(k-1)$，$k=1,2,dots$，$0<p<1$。求 $p$ 的 MLE。

  #strong[解]：似然
  $ L(p) = product_(i=1)^n p(1-p)^(x_i-1) = p^n (1-p)^(sum x_i - n). $
  $ l(p) = n ln p + (sum x_i - n) ln(1-p). $
  $ dot(l)(p) = frac(n,p) - frac(sum x_i - n,1-p) = 0. $
  解得 $n(1-p)=p(sum x_i-n)$，即 $n=p sum x_i$，故
  $ hat(p) = frac(n,sum x_i) = frac(1,overline(X)). $
  与矩估计一致。
]

#example("例 8：正态总体 N(μ,σ²) 的 MLE")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $N(mu,sigma^2)$，求 $(mu,sigma^2)$ 的 MLE。

  #strong[解]：
  $ L(mu,sigma^2) = product_(i=1)^n frac(1,sqrt(2pi)sigma) "e"^(-(x_i-mu)^2\/(2sigma^2)) = (2pi)^(-n\/2) sigma^(-n) "e"^(-(1\/(2sigma^2))sum(x_i-mu)^2). $
  $ l(mu,sigma^2) = -frac(n,2) ln(2pi) - frac(n,2) ln sigma^2 - frac(1,2sigma^2) sum (x_i-mu)^2. $
  对 $mu$ 求导：
  $ frac(partial l, partial mu) = frac(1,sigma^2) sum(x_i-mu)=0 quad => quad hat(mu)=overline(x). $
  对 $sigma^2$ 求导：
  $ frac(partial l, partial sigma^2) = -frac(n,2sigma^2) + frac(1,2sigma^4) sum(x_i-mu)^2 = 0. $
  代入 $mu=overline(x)$，得
  $ hat(sigma)^2 = frac(1,n) sum_(i=1)^n (x_i-overline(x))^2 = frac(n-1,n) S^2. $
  #key[方差的 MLE 是 $frac(1,n)sum(X_i-overline(X))^2$，不是无偏的 $S^2$；它是有偏但相合、渐近无偏的。]
]

#example("例 9：Hardy–Weinberg 平衡")[
  #strong[题目]：基因型 $A A, A a, a a$ 出现的概率分别为 $(1-theta)^2, 2theta(1-theta), theta^2$。现有 $n=1029$ 个样本，其中三种基因型的个体数分别为 $342,500,187$。求 $theta$ 的 MLE。

  #strong[解]：似然
  $ L(theta) = (1-theta)^(2 times 342) [2theta(1-theta)]^500 theta^(2 times 187). $
  取对数：
  $ l(theta) = 684 ln(1-theta)+500 ln 2+500 ln theta+500 ln(1-theta)+374 ln theta. $
  合并：
  $ l(theta) = "const" + 874 ln theta + 1184 ln(1-theta). $
  求导：
  $ dot(l)(theta) = frac(874,theta) - frac(1184,1-theta)=0 quad => quad 874(1-theta)=1184 theta. $
  故
  $ hat(theta) = frac(874,1184+874) = frac(874,2058) approx 0.425. $
  #key[这类题先按基因型计数合并指数，再求导；不要漏掉杂合子 $2theta(1-theta)$ 对两边的贡献。]
]

#example("例 10：定数截尾实验（指数分布）")[
  #strong[题目]：设灯泡寿命 $X ~ "Exp"(lambda)$。对 $n$ 只灯泡进行观测，试验进行到有 $r$ 只灯泡失效为止（定数截尾）。
  观测数据为失效的前 $r$ 个次序统计量 $X_((1)),dots,X_((r))$。求 $lambda$ 的 MLE。

  #strong[解]：样本似然（前 $r$ 个失效时刻的联合密度乘以剩余 $n-r$ 只在 $X_((r))$ 后仍存活的概率）：
  $ L(lambda) = n(n-1)dots(n-r+1) lambda^r "e"^(-lambda sum_(i=1)^r X_((i))) times "e"^(-lambda(n-r)X_((r))). $
  对数似然：
  $ l(lambda) = "const" + r ln lambda - lambda[sum_(i=1)^r X_((i)) + (n-r)X_((r))]. $
  求导：
  $ frac(partial l, partial lambda) = frac(r,lambda) - [sum_(i=1)^r X_((i))+(n-r)X_((r))]=0. $
  解得
  $ hat(lambda) = frac(r, sum_(i=1)^r X_((i)) + (n-r)X_((r))). $
  #key[截尾数据的似然不是简单的 $r$ 个指数密度之积：还要乘上“其余 $n-r$ 个都活过 $X_((r))$”的概率 $"e"^(-lambda(n-r)X_((r)))$。]
]

#example("例 11：Cauchy 分布（无显式解，数值解）")[
  #strong[题目]：设总体 $X ~ "Cauchy"(theta)$，密度
  $ f_theta(x) = frac(1,pi(1+(x-theta)^2)), quad theta in RR. $
  求 $theta$ 的 MLE。

  #strong[解]：由于 Cauchy 分布期望不存在，矩估计方法不可用。考虑似然：
  $ L(theta) = product_(i=1)^n frac(1,pi(1+(x_i-theta)^2)), $
  $ l(theta) = -n ln pi - sum_(i=1)^n ln(1+(x_i-theta)^2). $
  得分方程：
  $ sum_(i=1)^n frac(2(x_i-theta), 1+(x_i-theta)^2) = 0. $
  无显式解，需数值方法（如 Newton–Raphson 迭代）求解。
  课件给出 Newton–Raphson 迭代格式（不考）：
  $ theta^((k+1)) = theta^((k)) - {dot(l)(theta^((k)))}^(-1) dot(dot(l))(theta^((k))), $
  其中 $dot(l)$ 与 $dot(dot(l))$ 分别为一阶、二阶导数；二阶导计算困难时可用 Fisher 得分算法。
  #key[Cauchy 分布没有期望和方差，矩估计失效；MLE 只需密度，仍可用（但需求数值解）。]
]

#table(
  columns: (0.95fr, 1.6fr, 1.5fr, 1.1fr),
  align: (left, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([分布], [参数 MLE], [无偏性 / 备注], [相合性]),
  [$B(1,p)$], [$hat(p)=overline(X)$], [$overline(X)$ 无偏；$overline(X)(1-overline(X))$ 有偏], [是],
  [$P(lambda)$], [$hat(lambda)=overline(X)$], [$overline(X)$ 无偏；$"e"^(-overline(X))$ 有偏], [是],
  [$"Exp"(lambda)$], [$hat(lambda)=1\/overline(X)$], [有偏；$hat(1\/lambda)=overline(X)$ 无偏], [是],
  [$N(mu,sigma^2)$], [$hat(mu)=overline(X)$, $hat(sigma)^2=frac(n-1,n)S^2$], [$hat(mu),S^2$ 无偏；$hat(sigma)^2$ 有偏], [是],
  [$U(0,theta)$], [$hat(theta)=X_((n))$], [有偏；无偏修正 $frac(n+1,n)X_((n))$], [是],
  [$U(theta,theta+1)$], [$hat(theta) in [X_((n))-1, X_((1))]$], [MLE 不唯一], [—],
  [$G(p)$], [$hat(p)=1\/overline(X)$], [有偏；渐近无偏], [是],
  [Cauchy], [数值解], [不存在矩估计], [—],
)

#note("MLE 的优缺点")[
  #strong[优点]：充分利用分布信息；由不变性可得到参数的函数的 MLE；大样本下相合、渐近正态、渐近有效（见 6.5）。
  #strong[缺点]：需要知道分布的具体形式；似然可能不可导、无显式解、不唯一；有限样本下可能无偏性差（如 $U(0,theta)$）。
]

== UMVUE 与 Cramér–Rao 不等式

#defn("一致最小方差无偏估计（UMVUE）")[
  如果 $hat(theta)$ 是 $g(theta)$ 的无偏估计，且对 $g(theta)$ 的任意无偏估计 $hat(theta)_1$，都有
  $ op("Var")_theta(hat(theta)) <= op("Var")_theta(hat(theta)_1), quad forall theta in Theta, $
  则称 $hat(theta)$ 是 $g(theta)$ 的#strong[一致最小方差无偏估计]，简称 #strong[UMVUE]。
]

#note("三个基本问题")[
  + UMVUE 是否存在？
  + 如果存在，如何求？
  + 一个好的无偏估计方差要小，那么方差是否可以任意小？是否存在无偏估计方差的下界？
  1945 年和 1946 年印度统计学家 C. R. Rao 和瑞典统计学家 C. R. Cramér 先后证明了一个不等式，部分回答了第三个问题。
]

#defn("Fisher 信息")[
  假设总体 $X$ 的密度函数为 ${f(x;theta), theta in Theta subset RR}$（$X$ 可以是多维的）。定义
  $ I(theta) = op("E")[(frac(partial log f(X;theta), partial theta))^2]. $
  称 $I(theta)$ 为 $theta$ 的#strong[Fisher 信息]（Fisher information）。
  + $I(theta)$ 越大，表明样本包含的 $theta$ 的信息越多；极端情形：若 $f(x;theta)$ 与 $theta$ 无关，则 $I(theta)=0$。
  + 若 $X_1,dots,X_n$ 是来自总体 $X$ 的样本，每个样本包含信息 $I(theta)$，则 $n$ 个独立样本包含信息为 $n I(theta)$。
]

#note("Fisher 信息的另一种算法")[
  在正则条件下，
  $ I(theta) = -op("E")[frac(partial^2 log f(X;theta), partial theta^2)]. $
  推导：对 $integral f(x;theta) dif x=1$ 关于 $theta$ 求导两次，利用得分函数均值为 0 即得。
  #key[求 $I(theta)$ 时选方便的公式：先求得分 $partial log f\/partial theta$，再平方取期望；或直接求二阶导取负期望。]
]

#thm("Cramér–Rao 不等式")[
  假设 $T=T(bold(X))$ 为 $g(theta)$ 的任一#strong[无偏估计]，如果下列正则条件成立，则
  $ op("Var")(T) >= frac([g'(theta)]^2, n I(theta)). $
  特别地，当 $g(theta)=theta$ 时，不等式右边为
  $ frac(1, n I(theta)). $
]

#defn("正则条件（课件列出）")[
  保证 C-R 不等式成立，需要以下正则条件：
  + 总体 $X$ 的值域 $A={x: f(x;theta)>0}$ 与 $theta$ 无关；
  + 导数 $frac(partial log f(x;theta), partial theta)$ 对一切 $theta in Theta$ 存在；
  + 对于 $h(x)=1$ 或 $h(x)=t(x)$，积分与求导可交换：
    $ frac(partial, partial theta) integral h(x) f(x;theta) dif x = integral h(x) frac(partial, partial theta) f(x;theta) dif x; $
  + $0 < I(theta) < oo$；
  + $g(theta)$ 可微，记 $nabla g(theta)=g'(theta)$（高维时为梯度）。
  #key[支撑集依赖参数的分布（如 $U(0,theta)$）通常不满足正则条件，C-R 不等式不能直接套用！]
]

#note("C-R 不等式的证明思路")[
  记样本联合密度 $f(bold(x);theta)=product f(x_i;theta)$，得分
  $ Z = frac(partial ln f(bold(X);theta), partial theta) = sum_(i=1)^n frac(partial ln f(X_i;theta), partial theta). $
  由正则条件，
  $ op("E")(Z)=0, quad op("Var")(Z)=n I(theta). $
  又 $T$ 是 $g(theta)$ 的无偏估计，$op("E")_theta T=g(theta)$。对 $theta$ 求导：
  $ g'(theta)=op("E")[T Z] = op("Cov")(T,Z) + op("E")T op("E")Z = op("Cov")(T,Z). $
  由 Cauchy–Schwarz 不等式，
  $ [g'(theta)]^2 = [op("Cov")(T,Z)]^2 <= op("Var")(T) op("Var")(Z) = op("Var")(T) n I(theta). $
  移项即得
  $ op("Var")(T) >= frac([g'(theta)]^2, n I(theta)). $
  等号成立当且仅当 $T-g(theta)$ 与 $Z$ 成线性关系（几乎处处），即得分是 $T-g(theta)$ 的倍数。
]

#defn("有效估计与渐近有效估计")[
  + 若 $g(theta)$ 的某个无偏估计 $T$ 的方差达到 C-R 不等式的下界，则称 $T$ 为 $g(theta)$ 的#strong[有效估计]。
  + 无偏估计 $T$ 的#strong[效率]定义为
    $ e(T) = frac(1\/[n I(theta)], op("Var")(T)). $
  + 若 $lim_(n->oo) e(T_n)=1$，则称 $T_n$ 为 $theta$ 的#strong[渐近有效估计]。
]

#note("有效估计与 UMVUE 的关系")[
  + #hl[有效估计一定是 UMVUE]（因为它达到所有无偏估计方差的下界）；
  + #hl[反之不一定]：UMVUE 的方差可能严格大于 C-R 下界（下界不一定能达到）；
  + 有效估计也不一定存在（例如正态总体方差 $sigma^2$ 在 $mu$ 未知时，C-R 下界不能达到）。
]

#method("C-R 下界应用：四步")[
  + #strong[写密度]：$f(x;theta)$，取对数 $ln f$；
  + #strong[求得分与信息]：$frac(partial ln f, partial theta)$，$I(theta)=op("E")[("得分")^2]$ 或 $-op("E")[frac(partial^2 ln f, partial theta^2)]$；
  + #strong[写下界]：$[g'(theta)]^2\/[n I(theta)]$；若 $g(theta)=theta$ 则 $1\/[n I(theta)]$；
  + #strong[比较]：找一个无偏估计 $T$，算 $op("Var")T$；若相等，则 $T$ 有效（且是 UMVUE）；若严格大于，只能说未达到下界，不能据此否定 UMVUE。
]

#example("例：Bernoulli 总体，p 的 C-R 下界")[
  #strong[题目]：设 $X ~ B(1,p)$，$p in (0,1)$，$X_1,dots,X_n$ 为样本。求 $p$ 的无偏估计的方差下界，并判断 $overline(X)$ 是否为 UMVUE。

  #strong[解]：$f(x;p)=p^x(1-p)^(1-x)$，$log f(X;p)=X ln p+(1-X) ln(1-p)$。
  $ frac(partial log f, partial p) = frac(X,p) - frac(1-X,1-p). $
  $ I(p) = op("E")[(frac(X,p)-frac(1-X,1-p))^2] = frac(1,p)+frac(1,1-p) = frac(1,p(1-p)). $
  （验证：$X=1$ 时得分 $1\/p$，$X=0$ 时得分 $-1\/(1-p)$，平方期望 $p\/p^2+(1-p)\/(1-p)^2$。）
  故 $p$ 的任意无偏估计方差下界为
  $ frac(1, n I(p)) = frac(p(1-p),n). $
  而 $overline(X)$ 是 $p$ 的无偏估计，$op("Var")overline(X)=frac(p(1-p),n)$，达到下界。
  因此 $overline(X)$ 是 $p$ 的#hl[有效估计]（也是 UMVUE）。
]

#example("例：Poisson 总体，λ 的 C-R 下界")[
  #strong[题目]：设 $X ~ P(lambda)$，$X_1,dots,X_n$ 为样本。求 $lambda$ 的无偏估计方差下界，并判断 $overline(X)$。

  #strong[解]：$f(x;lambda)=frac(lambda^x,x!) "e"^(-lambda)$，
  $ ln f = X ln lambda - lambda - ln(X!), quad frac(partial ln f, partial lambda)=frac(X,lambda)-1. $
  $ I(lambda)=op("E")[(frac(X,lambda)-1)^2]=frac(op("Var")X,lambda^2)=frac(lambda,lambda^2)=frac(1,lambda). $
  （也可用二阶导：$-op("E")[-X\/lambda^2]=op("E")X\/lambda^2=1\/lambda$。）
  下界为 $frac(lambda,n)$。$overline(X)$ 无偏，$op("Var")overline(X)=lambda\/n$，达到下界，故 $overline(X)$ 是 $lambda$ 的有效估计 / UMVUE。
]

#example("例：正态总体均值 μ 的 C-R 下界")[
  #strong[题目]：设 $X ~ N(mu,sigma^2)$，$sigma^2$ 已知，$X_1,dots,X_n$ 为样本。求 $mu$ 的无偏估计方差下界。

  #strong[解]：$ln f(x;mu)=-ln sqrt(2pi)-frac(1,2)ln sigma^2-frac((x-mu)^2,2sigma^2)$。
  $ frac(partial ln f, partial mu)=frac(X-mu,sigma^2). $
  $ I(mu)=op("E")[(frac(X-mu,sigma^2))^2]=frac(op("Var")X,sigma^4)=frac(1,sigma^2). $
  （二阶导为 $-1\/sigma^2$。）
  下界为 $frac(1,n I(mu))=frac(sigma^2,n)$。$overline(X)$ 无偏且 $op("Var")overline(X)=sigma^2\/n$，达到下界，故 $overline(X)$ 是 $mu$ 的有效估计 / UMVUE。
]

#example("例：正态总体方差 σ² 的 C-R 下界（下界不一定达到）")[
  #strong[题目]：设 $X ~ N(mu,sigma^2)$，$X_1,dots,X_n$ 为样本，估计 $sigma^2$。求 C-R 下界，并与 $S^2$ 的方差比较。

  #strong[解]：$ln f(x;sigma^2)=-frac(1,2)ln(2pi)-frac(1,2)ln sigma^2-frac((x-mu)^2,2sigma^2)$。
  $ frac(partial ln f, partial sigma^2) = -frac(1,2sigma^2)+frac((X-mu)^2,2sigma^4). $
  $ frac(partial^2 ln f, partial (sigma^2)^2) = frac(1,2sigma^4)-frac((X-mu)^2,sigma^6). $
  $ I(sigma^2) = -op("E")[frac(partial^2 ln f, partial (sigma^2)^2)] = frac(1,2sigma^4). $
  （用平方期望也可：$op("Var")[(X-mu)^2]=2sigma^4$，故 $op("E")[(dots)^2]=frac(1,4sigma^4) op("Var")((X-mu)^2)+0=frac(1,2sigma^4)$。）
  下界为
  $ frac(1, n I(sigma^2)) = frac(2sigma^4,n). $
  而 $S^2$ 无偏，$op("Var")S^2=frac(2sigma^4,n-1) > frac(2sigma^4,n)$。
  #key[这说明 C-R 不等式的方差下界不一定能达到；但可以进一步证明 $S^2$ 仍是 $sigma^2$ 的 UMVUE（利用充分完备统计量，见后续课程）。所以“不是有效估计”不等于“不是 UMVUE”。]
]

#note("MLE 的渐近正态性与渐近有效性")[
  在一定正则条件下：
  + 若得分方程有唯一根 $hat(theta)_n$，则 $hat(theta)_n$ 是 $theta$ 的相合估计（Cramér 结果）；
  + $sqrt(n)(hat(theta)_n - theta) arrow.r.double^d N(0, I^(-1)(theta)), quad forall theta in Theta $；
  + MLE 在一定条件下是最优的渐近正态估计，即是#hl[渐近有效估计]；
  + 矩估计在正则条件下也是渐近正态的，但一般不如 MLE 有效。
  这解释了为什么大样本时常用 MLE：它把 Fisher 信息用到了极限。
]

== 区间估计（置信区间）

#defn("点估计的局限")[
  前面两节得到的都是#strong[点估计（Point Estimate）]：用一个具体数值估计 $mu$，如 $overline(x)=1%$。
  点估计的优点是简单易懂；缺点是#hl[精度无法确定，没有置信度]。
  理论上 $P(overline(X)=mu)=0$（连续型），所以不能指望点估计恰好等于真值；我们需要一个以点估计为中心、大小合适的区间，使它以很大的概率覆盖真值。
]

#defn("置信区间")[
  设总体 $X$ 具有分布函数 $F(x,theta)$，$theta$ 为未知参数；$bold(X)=(X_1,dots,X_n)$ 是来自该总体的样本。
  对事先给定的 $alpha$（$0<alpha<1$），若存在两个统计量
  $ hat(theta)_1 = hat(theta)_1(bold(X)), quad hat(theta)_2 = hat(theta)_2(bold(X)) $
  使得
  $ P(hat(theta)_1 <= theta <= hat(theta)_2) >= 1-alpha, quad forall theta in Theta, $
  则称随机区间 $[hat(theta)_1,hat(theta)_2]$ 为 $theta$ 的#strong[置信水平为 $1-alpha$ 的置信区间]；
  $1-alpha$ 称为#strong[置信水平（置信度）]；$hat(theta)_1$ 与 $hat(theta)_2$ 分别称为#strong[置信下限]与#strong[置信上限]。
]

#warn("置信水平的正确解释")[
  $theta$ 是固定的未知常数，随机的是区间 $[hat(theta)_1,hat(theta)_2]$。
  “95% 置信区间”不是“$theta$ 落在这个具体区间里的概率是 95%”（频率学派中 $theta$ 没有概率分布）；而是：
  #hl[如果重复抽样并每次按同样方法构造区间，约有 95% 的区间会覆盖真值 $theta$]。
  #key[对已经算出的一个具体区间，只能说“我们以 95% 的置信水平相信它覆盖了 $theta$”，不能说 $P(theta in [a,b])=0.95$。]
]

#defn("区间估计的优良性准则：Neyman 准则")[
  评价区间估计有两个因素：
  + #strong[精度]：估计误差区间的长度 $2 epsilon$（越短越好）；
  + #strong[置信度 / 置信系数]：这个区间包含真值的概率有多大（越接近 1 越好）。
  当样本量固定时，#hl[不能同时提高置信度和精度]：置信度越高，区间必须越长；精度越高，置信度越低。
  二十世纪三十年代，统计学家 J. Neyman 建立了区间估计的严格理论——置信区间理论：
  #hl[优先考虑置信度（达到指定 $1-alpha$）的条件下，使精度最优（区间最短 / 一致精确估计）]。
]

#method("枢轴量法：构造置信区间四步")[
  #strong[核心]：基于一个好的点估计 $T_n=T_n(bold(X))$。

  + #strong[找点估计]：为 $theta$ 选一个合理估计 $T_n$（通常是无偏 / MLE / 样本均值、样本方差等）。
  + #strong[构造枢轴量]：基于 $T_n$ 和 $theta$ 构造函数 $g(T_n,theta)$，使它的分布#hl[完全确定（与 $theta$ 无关）]，且对固定的 $T_n$，$g(T_n,theta)$ 作为 $theta$ 的函数有唯一反函数（通常单调）。
  + #strong[定分位数]：给定置信水平 $1-alpha$，确定 $A,B$ 使
    $ P(A <= g(T_n,theta) <= B) = 1-alpha. $
    （对称分布常取等尾；$F$、$chi^2$ 不按对称取，而按概率 $alpha\/2$ 分尾。）
  + #strong[反解区间]：由 $A <= g(T_n,theta) <= B$ 解出 $hat(theta)_1 <= theta <= hat(theta)_2$；检查单调方向，避免不等号反向。
]

#note("什么是枢轴量")[
  枢轴量（pivotal quantity）是样本与参数的函数，其分布不含未知参数。
  例：$frac(overline(X)-mu,sigma\/sqrt(n)) ~ N(0,1)$（$sigma$ 已知时）；
  $frac(overline(X)-mu,S\/sqrt(n)) ~ t(n-1)$（$sigma$ 未知时）；
  $frac((n-1)S^2,sigma^2) ~ chi^2(n-1)$。
  #key[枢轴量是“桥梁”：左边含未知参数，但它的分布已知；用分位数夹住它，再反解参数即可。]
]

=== 单正态总体参数的区间估计

#thm("单正态总体：均值 μ 的置信区间")[
  设 $X_1,dots,X_n$ 来自 $N(mu,sigma^2)$，置信水平 $1-alpha$。

  #strong[(1) 方差 $sigma^2=sigma_0^2$ 已知]：
  取枢轴量
  $ U = frac(overline(X)-mu, sigma_0\/sqrt(n)) ~ N(0,1). $
  取 $u_(alpha\/2)$ 满足 $P(|U|<=u_(alpha\/2))=1-alpha$（即 $P(U>u_(alpha\/2))=alpha\/2$），则
  $ P(overline(X)-u_(alpha\/2) frac(sigma_0,sqrt(n)) <= mu <= overline(X)+u_(alpha\/2) frac(sigma_0,sqrt(n))) = 1-alpha. $
  故 $mu$ 的 $1-alpha$ 置信区间为
  $ [overline(X)-u_(alpha\/2) frac(sigma_0,sqrt(n)), quad overline(X)+u_(alpha\/2) frac(sigma_0,sqrt(n))]. $
  常用：$u_(0.025)=1.96$，$u_(0.05)=1.645$，$u_(0.005)=2.576$。

  #strong[(2) 方差 $sigma^2$ 未知]：
  用 $S$ 估计 $sigma$，取
  $ T = frac(overline(X)-mu, S\/sqrt(n)) ~ t(n-1). $
  类似得到
  $ [overline(X)-t_(alpha\/2)(n-1) frac(S,sqrt(n)), quad overline(X)+t_(alpha\/2)(n-1) frac(S,sqrt(n))]. $
  #key[$sigma$ 已知用 $u$（正态）；$sigma$ 未知用 $t(n-1)$，且用 $S$ 替换 $sigma$；自由度是 $n-1$。]
]

#thm("单正态总体：方差 σ² 的置信区间")[
  设 $X_1,dots,X_n$ 来自 $N(mu,sigma^2)$，置信水平 $1-alpha$。

  #strong[(1) $mu$ 未知]：取枢轴量
  $ frac((n-1)S^2, sigma^2) ~ chi^2(n-1). $
  取分位数使
  $ P(chi^2_(1-alpha\/2)(n-1) <= frac((n-1)S^2, sigma^2) <= chi^2_(alpha\/2)(n-1)) = 1-alpha. $
  反解得
  $ [frac((n-1)S^2, chi^2_(alpha\/2)(n-1)), quad frac((n-1)S^2, chi^2_(1-alpha\/2)(n-1))]. $
  注意#key[下限除以较大的右尾分位数 $chi^2_(alpha\/2)$，上限除以较小的 $chi^2_(1-alpha\/2)$]。

  #strong[(2) $mu$ 已知]：取
  $ hat(sigma)^2 = frac(1,n) sum_(i=1)^n (X_i-mu)^2, quad frac(n hat(sigma)^2, sigma^2) ~ chi^2(n). $
  则 $sigma^2$ 的置信区间为
  $ [frac(n hat(sigma)^2, chi^2_(alpha\/2)(n)), quad frac(n hat(sigma)^2, chi^2_(1-alpha\/2)(n))]. $
  $sigma$ 的置信区间只要对 $sigma^2$ 区间两端开平方。
  #key[$mu$ 已知时自由度是 $n$，$mu$ 未知时自由度是 $n-1$；千万不能混。]
]

#note("最优性：为什么取等尾？")[
  对对称分布（正态、$t$），在固定置信水平下，取等尾 $alpha\/2$ 得到的区间长度最短（一致最精确）。
  对 $chi^2$、$F$ 等不对称分布，等尾（各 $alpha\/2$）不一定是长度最短；课件按等尾取（“最佳选择（等概率划分）”），考试按课件即可。
]

#example("例 2.1：铜的电阻率（σ 已知）")[
  #strong[题目]：在导电材料中，铜的电阻率仅大于银，但含杂质的铜电阻率会增大。现对某电缆厂提供的样品铜电阻率进行 12 次独立重复测量，测得数据如下：
  $ 0.0173, 0.0172, 0.0145, 0.0128, 0.0177, 0.0161, $
  $ 0.0156, 0.0151, 0.0138, 0.0159, 0.0140, 0.0146 $（单位略）。
  已知测量仪器的标准差 $sigma=0.0012$，测量没有系统偏差（$op("E")X$ 等于真实电阻率）。估计样品的电阻率。

  #strong[解]：计算样本均值 $overline(x)=0.0154$，$n=12$，$sigma=0.0012$。取 $1-alpha=0.95$，$u_(0.025)=1.96$：
  $ mu in [overline(x)-1.96 frac(sigma,sqrt(n)), overline(x)+1.96 frac(sigma,sqrt(n))] = [0.0154-1.96 frac(0.0012,sqrt(12)), 0.0154+1.96 frac(0.0012,sqrt(12))] approx [0.0147, 0.0161]. $
  即以 0.95 的概率保证样品铜的电阻率 $mu in [0.0147,0.0161]$。
]

#example("例 2：甲醛浓度（σ 未知，t 区间）")[
  #strong[题目]：为了确定某种溶液的甲醛浓度，取样得 4 个独立测定值的平均值 $overline(x)=8.34%$，标准差 $s=0.03%$，并设被测总体服从正态分布。求总体均值 $mu$ 的 95% 置信区间。

  #strong[解]：$1-alpha=0.95$，$n=4$，自由度 $n-1=3$。查表
  $ t_(alpha\/2)(n-1)=t_(0.025)(3)=3.182, quad frac(s,sqrt(n))=frac(0.03,2)=0.015. $
  故
  $ mu in [8.34-3.182 times 0.015, 8.34+3.182 times 0.015] = [8.34-0.0477, 8.34+0.0477] approx [8.29, 8.39] (%). $
  注意：小样本、$sigma$ 未知，必须用 $t$ 分布，不能用 1.96。
]

#example("例 2.5：德国黑森林化石年龄")[
  #strong[题目]：根据钾氩比估算出德国黑森林中发掘的 19 个化石样品的形成年龄（单位：百万年）：
  $ 249, 254, 243, 268, 253, 269, 287, 241, 273, $
  $ 306, 303, 280, 260, 256, 278, 344, 304, 283, 310. $
  假设每个样品估算年代都服从正态分布 $N(mu,sigma^2)$。求：
  (a) $sigma^2$ 置信水平为 0.95 的置信区间；
  (b) 标准差 $sigma$ 置信水平为 0.95 的置信区间。

  #strong[解]：$n=19$，$n-1=18$，$alpha\/2=0.025$，$1-alpha\/2=0.975$。计算得
  $ overline(x)=276.9, quad s^2=733.4. $
  查表：
  $ chi^2_(0.025)(18)=31.53, quad chi^2_(0.975)(18)=8.231. $
  (a)
  $ sigma^2 in [frac(18 times 733.4,31.53), frac(18 times 733.4,8.231)] = [418.7, 1603.8]. $
  (b) 由于 $sigma in [sqrt(418.7), sqrt(1603.8)]$ 等价于 $sigma^2 in [418.7,1603.8]$，
  $ sigma in [20.46, 40.05]. $
  #key[$chi^2$ 区间两端是“小的数除以大的分位数，大的数除以小的分位数”，所以下限反而用 $chi^2_(0.025)$，上限用 $chi^2_(0.975)$。]
]

=== 两正态总体参数的区间估计

设总体 $X ~ N(mu_1,sigma_1^2)$，$Y ~ N(mu_2,sigma_2^2)$，两总体独立；$X_1,dots,X_(n_1)$ 与 $Y_1,dots,Y_(n_2)$ 分别为样本。
记
$ overline(X)=frac(1,n_1)sum X_i, quad S_1^2=frac(1,n_1-1)sum(X_i-overline(X))^2, $
$ overline(Y)=frac(1,n_2)sum Y_j, quad S_2^2=frac(1,n_2-1)sum(Y_j-overline(Y))^2. $

#thm("两正态总体均值差 μ₁−μ₂ 的置信区间")[
  #strong[(a) 方差 $sigma_1^2,sigma_2^2$ 已知]：
  $ U = frac(overline(X)-overline(Y)-(mu_1-mu_2), sqrt(sigma_1^2\/n_1+sigma_2^2\/n_2)) ~ N(0,1). $
  置信区间为
  $ [overline(X)-overline(Y) - u_(alpha\/2) sqrt(frac(sigma_1^2,n_1)+frac(sigma_2^2,n_2)), quad overline(X)-overline(Y) + u_(alpha\/2) sqrt(frac(sigma_1^2,n_1)+frac(sigma_2^2,n_2))]. $

  #strong[(b) 方差未知但相等 $sigma_1^2=sigma_2^2=sigma^2$]：
  用合并方差
  $ S_w^2 = frac((n_1-1)S_1^2+(n_2-1)S_2^2, n_1+n_2-2). $
  取
  $ T = frac(overline(X)-overline(Y)-(mu_1-mu_2), S_w sqrt(frac(1,n_1)+frac(1,n_2))) ~ t(n_1+n_2-2). $
  置信区间为
  $ [overline(X)-overline(Y) - t_(alpha\/2)(n_1+n_2-2) S_w sqrt(frac(1,n_1)+frac(1,n_2)), quad overline(X)-overline(Y) + t_(alpha\/2)(n_1+n_2-2) S_w sqrt(frac(1,n_1)+frac(1,n_2))]. $

  #strong[(c) 方差比已知 $sigma_1^2\/sigma_2^2=b^2$ 但 $sigma_1^2,sigma_2^2$ 未知]：
  令
  $ S_b^2 = frac((n_1-1)S_1^2\/b^2 + (n_2-1)S_2^2, n_1+n_2-2), quad b^2=frac(sigma_1^2,sigma_2^2). $
  则 $S_b^2$ 是 $sigma_2^2$ 的无偏估计，且
  $ T = frac(overline(X)-overline(Y)-(mu_1-mu_2), S_b sqrt(b^2\/n_1+1\/n_2)) ~ t(n_1+n_2-2). $
  置信区间为
  $ overline(X)-overline(Y) +- t_(alpha\/2)(n_1+n_2-2) S_b sqrt(frac(b^2,n_1)+frac(1,n_2)). $
]

#note("两总体均值差：怎么选公式")[
  + 两方差都已知：正态 $z$ 公式；
  + 两方差都不知但相等：合并 $t$ 公式（最常考）；
  + 两方差比已知为 $b^2$：用 $S_b^2$ 的 $t$ 公式（拓展）；
  + 两方差都不知且不等：不能直接用上述 $t$，大样本可用近似（Welch），非本课程重点。
]

#thm("两正态总体方差比 σ₁²/σ₂² 的置信区间")[
  取枢轴量
  $ eta = frac(S_1^2\/sigma_1^2, S_2^2\/sigma_2^2) = frac(S_1^2, S_2^2) dot frac(sigma_2^2, sigma_1^2) ~ F(n_1-1,n_2-1). $
  由
  $ P(f_(1-alpha\/2)(n_1-1,n_2-1) <= eta <= f_(alpha\/2)(n_1-1,n_2-1)) = 1-alpha, $
  反解得 $frac(sigma_1^2,sigma_2^2)$ 的置信区间：
  $ [frac(S_1^2\/S_2^2, f_(alpha\/2)(n_1-1,n_2-1)), quad frac(S_1^2\/S_2^2, f_(1-alpha\/2)(n_1-1,n_2-1))]. $
  其中 $f_(alpha\/2)(n_1-1,n_2-1)$ 是分子自由度 $n_1-1$、分母自由度 $n_2-1$ 的上侧 $alpha\/2$ 分位数。
  注意
  $ f_(1-alpha\/2)(n_1-1,n_2-1) = frac(1, f_(alpha\/2)(n_2-1,n_1-1)). $
  #key[方差比的区间：估计值 $S_1^2\/S_2^2$ 除以两个 $F$ 分位数；下限除以较大的 $f_(alpha\/2)$，上限除以较小的 $f_(1-alpha\/2)$；查表时若只有右尾表，用倒数换算并交换自由度。]
]

#example("例 3.1：两个渔场的鲫鱼质量差")[
  #strong[题目]：$X,Y$ 两个渔场在春季放养相同的鲫鱼苗，但使用不同的饲料饲养。三个月后，从 $X$ 渔场打捞出 16 条鲫鱼，从 $Y$ 渔场打捞出 14 条，分别称量并算得：
  $ overline(x)_n=0.181, quad S_1=0.021; quad overline(y)_m=0.185, quad S_2=0.020. $
  假设 $X,Y$ 渔场的鲫鱼质量分别服从 $N(mu_1,sigma^2)$ 与 $N(mu_2,sigma^2)$，且两者方差相等。求 $mu_1-mu_2$ 的置信水平为 0.95 的置信区间。

  #strong[解]：$n=16,m=14$，自由度 $n+m-2=28$，$alpha\/2=0.025$，查表 $t_(0.025)(28)=2.048$。
  $ S_w^2 = frac(15 times 0.021^2+13 times 0.020^2, 28) approx 0.00042196, quad S_w approx 0.02054. $
  于是
  $ overline(x)-overline(y) = 0.181-0.185 = -0.004, $
  $ S_w sqrt(frac(1,16)+frac(1,14)) approx 0.02054 times 0.36596 approx 0.00752, $
  误差限 $2.048 times 0.00752 approx 0.0154$。
  故 $mu_1-mu_2$ 的 95% 置信区间为
  $ [-0.004-0.0154, -0.004+0.0154] = [-0.0194, 0.0114]. $
  区间包含 0，说明在 95% 置信水平下不能认为两渔场鲫鱼平均质量有显著差异（对应假设检验中的“不拒绝 $mu_1=mu_2$”）。
]

#example("两正态总体的 MLE 与无偏修正（课件问题）")[
  #strong[题目]：设 $X ~ N(mu_1,sigma_1^2)$，$Y ~ N(mu_2,sigma_2^2)$，两样本独立，样本量 $n,m$。

  #strong[(1) 求 $(mu_1,mu_2,sigma_1^2,sigma_2^2)$ 的 MLE]：
  似然分解为两组，分别求：
  $ hat(mu)_1=overline(X), quad hat(mu)_2=overline(Y), $
  $ hat(sigma)_1^2=frac(1,n)sum(X_i-overline(X))^2, quad hat(sigma)_2^2=frac(1,m)sum(Y_j-overline(Y))^2. $

  #strong[(2) 若 $sigma_1^2=sigma_2^2=sigma^2$，求 $(mu_1,mu_2,sigma^2)$ 的 MLE]：
  $ hat(mu)_1=overline(X), quad hat(mu)_2=overline(Y), quad hat(sigma)^2=frac(1,n+m)[sum(X_i-overline(X))^2+sum(Y_j-overline(Y))^2] = frac((n-1)S_1^2+(m-1)S_2^2,n+m). $

  #strong[(3) 问题 2 中的 MLE 无偏吗？修正为无偏；修正后是否 UMVUE？]：
  三个估计都有偏项：$hat(sigma)^2$ 的期望为 $frac(n+m-2,n+m)sigma^2$，有偏；$op("E")hat(mu)_1=mu_1$、$op("E")hat(mu)_2=mu_2$ 无偏。
  无偏修正：
  $ hat(sigma)_"无偏"^2 = frac(n+m,n+m-2) hat(sigma)^2 = frac((n-1)S_1^2+(m-1)S_2^2,n+m-2) = S_w^2. $
  可以证明 $S_w^2$ 是 $sigma^2$ 的 UMVUE（利用正态分布充分完备统计量）。
  #key[两个正态总体等方差时，合并方差 $S_w^2$ 是 $sigma^2$ 的无偏估计；MLE 是 $frac(n+m-2,n+m)S_w^2$，有偏。]
]

=== 非正态总体的置信区间（大样本）

#thm("非正态总体均值的近似置信区间")[
  设 $X_1,dots,X_n$ 是来自总体 $X$ 的样本，$op("E")X=mu$，$op("Var")X=sigma^2<oo$。当 $n$ 较大时，由中心极限定理
  $ frac(overline(X)-mu, S\/sqrt(n)) approx N(0,1) $
  近似成立。因此 $mu$ 的置信水平近似为 $1-alpha$ 的置信区间为
  $ [overline(X)-z_(alpha\/2) frac(S,sqrt(n)), quad overline(X)+z_(alpha\/2) frac(S,sqrt(n))]. $
  这里用样本标准差 $S$ 替代未知的 $sigma$（由大数定律 $S->p sigma$）。
]

#example("例 4.1：血小板数的置信区间")[
  #strong[题目]：随机抽样调查了 30 个 30 岁健康公民的血小板数（单位：万/mm³）：
  $ 26,19,18,16,26,17,20,20,19,22,19,12,29,15,22, $
  $ 19,27,25,28,24,35,28,19,23,31,30,23,30,17,22. $
  用 $mu$ 表示 30 岁健康公民血小板数的总体均值。
  (a) 求 $mu$ 置信水平为 $1-alpha=0.95$ 的置信区间；
  (b) 求 $mu$ 置信水平为 0.95 的单侧置信下限与上限；
  (c) 求 $mu$ 置信水平为 0.90 的置信区间。

  #strong[解]：$n=30$，计算得 $overline(x)=22.7$，$S=5.45$。用正态近似（$n=30$ 较大）：
  (a) $z_(0.025)=1.96$，
  $ [22.7-1.96 times 5.45\/sqrt(30), 22.7+1.96 times 5.45\/sqrt(30)] approx [20.75, 24.65]. $
  (b) 单侧 0.95 用 $z_(0.05)=1.645$：
  $ underline(mu) = 22.7-1.645 times 5.45\/sqrt(30) approx 21.06, quad overline(mu) = 22.7+1.645 times 5.45\/sqrt(30) approx 24.34. $
  所以单侧置信下限 21.06，单侧置信上限 24.34。（课件此处下限印成 20.06，按同式应为 21.06，系笔误。）
  (c) 因为 $z_(0.05)=z_(0.10\/2)$，所以 $[underline(mu),overline(mu)] = [21.06,24.34]$ 恰好也是 $mu$ 置信水平 0.90 的双侧置信区间。
  #key[同一个 $z_{0.05}=1.645$ 既给出单侧 95% 下限/上限，也给出双侧 90% 区间；别把 0.95 和 1.96 配错。]
]

#example("一般参数的渐近置信区间")[
  #strong[题目]：设总体 $X$ 有密度 ${f(x;theta):theta in Theta subset RR}$，$X$ 可以多维；$hat(theta)$ 是 $theta$ 的相合估计，满足渐近正态性：
  $ sqrt(n)(hat(theta)-theta) arrow.r.double^d N(0, Sigma(theta)). $
  则
  $ eta = frac(sqrt(n)(hat(theta)-theta), sqrt(Sigma(hat(theta)))) arrow.r.double^d N(0,1). $
  由此构造 $theta$ 的置信水平近似为 $1-alpha$ 的置信区间：
  $ (hat(theta) - u_(alpha\/2) frac(sqrt(Sigma(hat(theta))), sqrt(n)), quad hat(theta) + u_(alpha\/2) frac(sqrt(Sigma(hat(theta))), sqrt(n))). $
  对 MLE，$Sigma(theta)=I^(-1)(theta)$；用 $I(hat(theta))$ 代替 $I(theta)$ 即可。
  #key[这就是“大样本区间”的统一公式：点估计 $±$ 分位数 $×$ 标准误；MLE 的标准误为 $1\/sqrt(n I(hat(theta)))$。]
]

#method("区间估计题型总览")[
  #table(
    columns: (1.35fr, 1.2fr, 1.7fr),
    align: (left, left, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([场景], [枢轴量], [区间]),
    [单正态 $mu$，$sigma$ 已知], [$frac(overline(X)-mu,sigma\/sqrt(n)) ~ N(0,1)$], [$overline(X) +- u_(alpha\/2)sigma\/sqrt(n)$],
    [单正态 $mu$，$sigma$ 未知], [$frac(overline(X)-mu,S\/sqrt(n)) ~ t(n-1)$], [$overline(X) +- t_(alpha\/2)(n-1)S\/sqrt(n)$],
    [单正态 $sigma^2$，$mu$ 未知], [$frac((n-1)S^2,sigma^2) ~ chi^2(n-1)$], [$[frac((n-1)S^2,chi^2_(alpha\/2)), frac((n-1)S^2,chi^2_(1-alpha\/2))]$],
    [单正态 $sigma^2$，$mu$ 已知], [$frac(n hat(sigma)^2,sigma^2) ~ chi^2(n)$], [$[frac(n hat(sigma)^2,chi^2_(alpha\/2)), frac(n hat(sigma)^2,chi^2_(1-alpha\/2))]$],
    [两正态 $mu_1-mu_2$，方差已知], [$U ~ N(0,1)$], [$overline(X)-overline(Y) +- u_(alpha\/2)sqrt(sigma_1^2\/n_1+sigma_2^2\/n_2)$],
    [两正态 $mu_1-mu_2$，方差未知相等], [$T ~ t(n_1+n_2-2)$], [$overline(X)-overline(Y) +- t_(alpha\/2)(n_1+n_2-2)S_w sqrt(1\/n_1+1\/n_2)$],
    [两正态 $sigma_1^2\/sigma_2^2$], [$F(n_1-1,n_2-1)$], [$[frac(S_1^2\/S_2^2,f_(alpha\/2)), frac(S_1^2\/S_2^2,f_(1-alpha\/2))]$],
    [非正态 $mu$，大样本], [CLT 近似 $N(0,1)$], [$overline(X) +- z_(alpha\/2)S\/sqrt(n)$],
  )
]

#warn("区间估计的六个高频错误")[
  + #key[$sigma$ 已知却用 $t$；$sigma$ 未知却用 $z$]：看总体方差是否已知，不能看样本标准差。
  + #key[自由度错]：单样本 $t$ 是 $n-1$；两样本合并 $t$ 是 $n_1+n_2-2$；单样本 $chi^2$ 是 $n-1$（$mu$ 未知）或 $n$（$mu$ 已知）。
  + #key[$chi^2$、$F$ 分位数方向]：区间下限除以较大的右尾分位数；上限除以较小的；$F$ 左尾要用倒数换算并交换自由度。
  + #key[置信水平解释错]：不能说“$theta$ 落在已算出的区间的概率为 95%”；只能说有 95% 置信水平。
  + #key[单侧与双侧]：单侧 95% 用 $z_{0.05}$；双侧 95% 用 $z_{0.025}$；双侧 90% 也用 $z_{0.05}$，不要混。
  + #key[两样本方差不齐]：不能直接套合并方差 $t$ 公式；只有“方差相等”才合并。
]

== 本章总结与题型对照

#table(
  columns: (1.25fr, 1.55fr, 1.75fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题型], [识别信号], [固定动作]),
  [无偏性验证], [$E hat(theta)=theta$], [求期望；样本方差用 $sum X_i^2-n overline(X)^2$],
  [有效性比较], [两个无偏估计], [算方差；可能用 C-R 下界；注意 UMVUE],
  [相合性证明], [$hat(theta)->p theta$], [偏差 + 方差 ->0；或大数定律 / 直接算概率],
  [MSE 比较], [有偏估计之间], [$op("MSE")=op("Var")+op("Bias")^2$；均匀分布 $U(0,theta)$ 是经典],
  [矩估计], [“求矩估计”], [列总体矩方程，用样本矩替换，解参数],
  [MLE], [“求极大似然估计”], [写似然，取对数，求导；边界 / 示性函数 / 不唯一],
  [C-R 下界], [“Fisher 信息 / 方差下界”], [写 $ln f$，求得分，$I$，下界；比较无偏估计方差],
  [单正态区间], [“均值的置信区间 / 方差的置信区间”], [$sigma$ 已知 $z$；未知 $t$；方差用 $chi^2$],
  [两正态区间], [“均值差 / 方差比”], [方差已知 $z$；未知相等合并 $t$；方差比 $F$],
  [大样本区间], [非正态、$n$ 大], [CLT + $S$ 替代 $sigma$；$z$ 分位数],
)

#exam("考前必背")[
  + #hl[无偏]：$op("E")hat(theta)=theta$；$op("E")overline(X)=mu$，$op("E")S^2=sigma^2$；$op("MSE")=op("Var")+op("Bias")^2$。
  + #hl[相合]：$hat(theta)->p theta$；渐近无偏 + 方差->0 是充分条件。
  + #hl[矩估计]：$A_k->p op("E")X^k$，用样本矩替换总体矩；$hat(mu)=overline(X)$，$hat(sigma)^2=frac(1,n)sum(X_i-overline(X))^2$。
  + #hl[MLE]：$L(theta)=product f(x_i;theta)$，$dot(l)(theta)=0$；不变性 $hat(g(theta))=g(hat(theta))$；边界情形单列。
  + #hl[Fisher 信息]：$I(theta)=op("E")[(partial ln f\/partial theta)^2]=-op("E")[partial^2 ln f\/partial theta^2]$；样本信息 $n I$。
  + #hl[C-R]：$op("Var")T >= [g'(theta)]^2\/[n I(theta)]$；有效 ⇔ 达到下界；有效 ⇒ UMVUE，反之不一定。
  + #hl[单正态区间]：$mu$：$overline(X)+-u_(alpha\/2)sigma\/sqrt(n)$（已知）或 $overline(X)+-t_(alpha\/2)(n-1)S\/sqrt(n)$（未知）；$sigma^2$：$frac((n-1)S^2,chi^2)$。
  + #hl[两正态区间]：$mu_1-mu_2$：等方差合并 $t$；$sigma_1^2\/sigma_2^2$：$F$ 区间；$S_w^2=frac((n_1-1)S_1^2+(n_2-1)S_2^2,n_1+n_2-2)$。
]

#selfcheck[
  + 无偏性与相合性分别是什么？能互相推出吗？
  + 设 $X_i$ iid $U(0,theta)$，求矩估计与 MLE，并说明 $n>=3$ 时哪个 MSE 更小。
  + 设 $X_i$ iid $B(1,p)$，求 Fisher 信息与 $p$ 的无偏估计的 C-R 下界。
  + 正态总体 $sigma$ 未知时，$mu$ 的 95% 置信区间怎么写？
  + 如何正确解释“95% 置信区间”？为什么不能说 $P(theta in [a,b])=0.95$？
]
