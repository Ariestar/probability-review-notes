#import "template.typ": *

= 第四章 大数定律与中心极限定理

#chguide(
  [当 $n -> oo$ 时，样本均值稳定到哪里（LLN），误差的波动是什么形状（CLT）。],
  [收敛方式 $->$ Chebyshev / Bernoulli / Khinchin 大数定律 $->$ 二项正态逼近 $->$ De Moivre–Laplace / Levy–Lindberg / Lyapunov / Lindeberg],
  [必算：Chebyshev 估计、CLT 近似、二项连续性修正；必证：Chebyshev 大数定律；理解：Lyapunov / Lindeberg 条件、Monte Carlo],
  [期望与方差、Chebyshev 不等式、正态分布],
  [LLN 管位置，CLT 管形状；看到和或均值先标准化，离散概率记得 $±0.5$],
)

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：前三章研究固定有限个随机变量的分布；本章研究当 $n -> oo$ 时随机变量序列的极限行为。
    大数定律回答“样本均值是否稳定到总体均值”，中心极限定理回答“样本均值偏离总体均值的波动近似服从什么分布”。
    前者是#hl[频率稳定性的理论依据]，后者是#hl[正态分布为什么无处不在]的理论解释，也是后面统计量抽样分布、区间估计的根基。
    核心提醒：#key[大数定律是“位置”的收敛，中心极限定理是“形状”的收敛]。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.7fr, 0.6fr, 2.1fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [依分布 / 依概率 / 几乎处处收敛], [★★], [概念辨析、反例、收敛关系],
    [Chebyshev 大数定律], [★★★], [证明 $overline(X)_n ->p mu$、估计概率],
    [Bernoulli 大数定律], [★★★], [频率收敛到概率、$f_n(A) ->p p$],
    [Khinchin 大数定律], [★★], [只要求一阶矩存在、条件辨析],
    [Monte Carlo 方法], [★★], [用样本均值估计积分 / 概率],
    [二项分布的正态逼近], [★★★], [连续性修正、$P(S_n<=k)$ 近似],
    [De Moivre–Laplace 定理], [★★★], [二项分布标准化],
    [Levy–Lindberg 定理], [★★★], [独立同分布和的中心极限定理],
    [Lyapunov / Lindeberg 定理], [★★], [条件识别、独立不同分布],
  )
]

#insight("本章一句话")[
  大数定律是“一阶”结论：$overline(X)_n - mu -> 0$（靠 Chebyshev 或特征函数）；
  中心极限定理是“二阶”结论：把误差放大 $sqrt(n)$ 后，$sqrt(n)(overline(X)_n - mu)$ 的形状趋于 $N(0,sigma^2)$。
  #key[只有大数定律，只知道“会靠近”，不知道靠近得多快、误差有多大；只有中心极限定理，不能保证均值本身一致。] 两者配合才完整。
]

#defn("研究极限的必要性")[
  回忆概率的统计定义：设 $f_n(A)$ 表示事件 $A$ 在 $n$ 次独立重复试验中发生的频率，则
  $ f_n(A) -> P(A). $
  但“$->$”是什么意义下的收敛？频率是随机变量，不能用普通数列极限；必须先定义#strong[随机变量序列的收敛]，再证明上述结论。
]

== 收敛性定义

#defn("依分布收敛（convergence in distribution）")[
  设 $X, X_n, n>=1$ 是定义在概率空间 $(Omega, cal(F), P)$ 上的随机变量，分布函数分别为 $F(x), F_n(x)$。
  若对 $F$ 的每个连续点 $x$ 都有
  $ lim_(n->oo) F_n(x) = F(x), $
  则称随机变量列 $X_n$ #strong[依分布收敛]于 $X$，记作
  $ X_n arrow.r.double^d X. $
  若 $F$ 处处连续（如正态分布），则“对每个连续点”就等同于“对任意 $x in RR$”。
]

#note("依分布收敛只看分布")[
  $X_n ->d X$ 只涉及 $X_n$ 与 $X$ 的#hl[边缘分布函数]，并不要求它们定义在同一个概率空间上，也不要求样本点逐个靠近。
  例如 $X_n ~ N(0,1)$ 且 $X ~ N(0,1)$，即使 $X_n$ 与 $X$ 相互独立，也有 $X_n ->d X$；但 $X_n - X ~ N(0,2)$，显然不依概率趋于 0。
]

#defn("依概率收敛（convergence in probability）")[
  若对任意 $epsilon > 0$，都有
  $ lim_(n->oo) P(|X_n - X| >= epsilon) = 0, $
  则称随机变量列 $X_n$ #strong[依概率收敛]于 $X$，记作
  $ X_n arrow.r.double^p X. $
  直观：$X_n$ 落在 $X$ 的任一固定 $epsilon$-邻域之外的概率趋于 0；$X_n$ 与 $X$ 必须定义在同一概率空间上。
]

#defn("几乎处处收敛（almost sure convergence）")[
  若
  $ P(omega: lim_(n->oo) X_n(omega) = X(omega)) = 1, $
  则称 $X_n$ #strong[几乎处处收敛]于 $X$（也称#strong[以概率 1 收敛]或#strong[强收敛]），记作
  $ X_n arrow.r.double^("a.s.") X. $
  去掉一个零概率事件后，它就是普通数列的逐点收敛。
]

#table(
  columns: (0.95fr, 1.75fr, 1.65fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([收敛方式], [定义核心], [直观 / 常用工具]),
  [几乎处处 $X_n ->^("a.s.") X$], [$P(lim X_n = X)=1$], [几乎每个样本路径最终靠近；Borel–Cantelli、级数],
  [依概率 $X_n ->^p X$], [$forall epsilon>0, P(|X_n-X|>=epsilon)->0$], [例外事件概率趋于 0；Chebyshev、Markov],
  [依分布 $X_n ->^d X$], [$F_n(x)->F(x)$（连续点）], [只看分布形状；CLT、特征函数、Slutsky],
)

#thm("三种收敛的关系")[
  + 几乎处处收敛 $=>$ 依概率收敛：$X_n ->^("a.s.") X => X_n ->^p X$。
  + 依概率收敛 $=>$ 依分布收敛：$X_n ->^p X => X_n ->^d X$。
  + 若 $c$ 为常数，则 $X_n ->^d c <=> X_n ->^p c$。
  + 若 $X_n ->^p X$，则存在子列 $X_(n_k) ->^("a.s.") X$。
  + 反之一般不成立：#hl[依分布收敛不能推出依概率收敛]（除非极限是常数）；#hl[依概率收敛不能推出几乎处处收敛]（只能抽子列）。
]

#warn("四个常见误区")[
  + #key[混淆 $->^d$ 与 $->^p$]：$X_n ->^d X$ 不要求 $X_n-X ->^p 0$；反例：独立同分布序列 $X_n$ 与 $X$ 同分布。
  + #key[分布函数不连续点]：定义依分布收敛时只要求在 $F$ 的连续点收敛；若 $F$ 有跳跃，$F_n$ 在跳跃点可能不收敛到 $F$。
  + #key[几乎处处不是“概率大”]：$P(|X_n-X|<epsilon)$ 很大只说明依概率；几乎处处要求同一零测集之外所有 $omega$ 都收敛。
  + #key[极限随机变量不唯一]：依分布收敛的极限只在“同分布”意义下唯一；依概率极限在几乎处处意义下唯一。
]

#method("证明收敛：三条路")[
  + #strong[证依概率]：直接算 $P(|X_n-X|>=epsilon)$，常用 Chebyshev：
    $ P(|X_n - X| >= epsilon) <= frac(op("E")|X_n-X|^2, epsilon^2). $
    若右边趋于 0，则 $X_n ->^p X$。
  + #strong[证依分布]：求 $F_n(x)$ 的极限，或把 $X_n$ 写成独立和并套中心极限定理；连续映射定理与 Slutsky 定理可组合。
  + #strong[证几乎处处]：用 Borel–Cantelli：若对每个 $epsilon>0$，
    $ sum_(n=1)^oo P(|X_n-X|>epsilon) < oo, $
    则 $X_n ->^("a.s.") X$；也可利用单调收敛 / 强大数定律。
  + #strong[证不收敛]：找一个 $epsilon>0$ 使 $P(|X_n-X|>=epsilon)$ 不趋于 0，或找子列极限不同。
]

#note("Lp 收敛（补充）")[
  若 $op("E")|X_n-X|^p -> 0$（$p>0$），则称 $X_n$ 依 $L^p$ 收敛于 $X$，记 $X_n ->^(L^p) X$。
  由 Markov 不等式，$X_n ->^(L^p) X => X_n ->^p X$（$p>0$）；反之不成立。
  当 $p=2$ 时，$L^2$ 收敛比依概率收敛更强，常用于验证均方误差趋于 0。
]

== 大数定律

#defn("大数定律")[
  设 $X_1, X_2, dots$ 是随机变量序列，若存在常数 $a$ 使
  $ frac(1,n) sum_(i=1)^n X_i arrow.r.double^p a quad ("或" arrow.r.double^("a.s.") a), $
  则称该随机变量序列服从#strong[大数定律]。这里 $a$ 通常是 $op("E")X_i$（同分布时）或平均期望。
]

#thm("Chebyshev 大数定律（独立同分布，二阶矩存在）")[
  设随机变量序列 ${X_n, n>=1}$ 独立同分布，期望和方差存在：
  $ op("E")(X_i) = mu, quad op("Var")(X_i) = sigma^2 < oo. $
  记 $overline(X)_n = frac(1,n) sum_(i=1)^n X_i$，则
  $ overline(X)_n arrow.r.double^p mu, $
  即对任意 $epsilon>0$，
  $ lim_(n->oo) P(|overline(X)_n - mu| >= epsilon) = 0. $
]

#strong[证明]：由线性性，
$ op("E")(overline(X)_n) = frac(1,n) sum_(i=1)^n op("E")(X_i) = mu. $
由独立性（不相关即可），
$ op("Var")(overline(X)_n) = frac(1,n^2) sum_(i=1)^n op("Var")(X_i) = frac(sigma^2,n). $
对 $overline(X)_n$ 用 Chebyshev 不等式：
$ P(|overline(X)_n - mu| >= epsilon) <= frac(op("Var")(overline(X)_n), epsilon^2) = frac(sigma^2, n epsilon^2) -> 0 quad (n->oo). $
故 $overline(X)_n ->^p mu$。证毕。

#note("这份证明给了什么额外信息？")[
  证明不仅给出收敛，还给出#hl[非渐近误差界]：
  $ P(|overline(X)_n - mu| < epsilon) >= 1 - frac(sigma^2, n epsilon^2). $
  由此可反解样本量：若要求误差不超过 $epsilon$ 的概率至少 $1-delta$，只需
  $ n >= frac(sigma^2, epsilon^2 delta). $
  这正是“用频率估计概率 / 用样本均值估计总体均值”时样本量估算的雏形（对比第六章置信区间）。
  另外，若把 $epsilon$ 取为 $1/k$ 并对 $k$ 求和，$sum_n P(|overline(X)_n-mu|>=epsilon)<oo$，由 Borel–Cantelli 还可得到几乎处处收敛（强大数定律的特例）。
]

#warn("Chebyshev 大数定律的条件")[
  + #key[独立同分布]：证明中用了同分布（同 $mu,sigma^2$）与独立性（方差相加）。若只不相关、方差存在且 $frac(1,n^2)sum op("Var")(X_i)->0$，结论仍成立。
  + #key[方差有限]：若 $sigma^2=oo$，Chebyshev 不等式不能用；但 Khinchin 定理说明只要一阶矩存在仍可收敛。
  + #key[结论是依概率收敛]：不排除某些样本路径不收敛；几乎处处收敛需要更强工具（Kolmogorov 强大数定律）。
]

#thm("Bernoulli 大数定律（频率稳定到概率）")[
  设在 $n$ 重 Bernoulli 试验中事件 $A$ 发生的次数为 $n_A$，$P(A)=p$，则事件 $A$ 发生的频率
  $ f_n(A) = frac(n_A,n) arrow.r.double^p p. $
  即
  $ lim_(n->oo) P(|frac(n_A,n)-p| >= epsilon) = 0 quad (forall epsilon>0). $
]

#strong[证明]：令
$ X_i = cases(1 & quad "第" i "次试验中" A "发生", 0 & quad "第" i "次试验中" A "不发生"). $
则 $X_1,dots,X_n$ 独立同分布，$X_i ~ B(1,p)$，$n_A = sum_(i=1)^n X_i$，且
$ op("E")(X_i)=p, quad op("Var")(X_i)=p(1-p). $
由 Chebyshev 大数定律，$frac(n_A,n)=overline(X)_n ->^p p$。证毕。

#note("频率与概率的桥梁")[
  这正是概率统计定义（频率稳定性）的严格表述：#hl[频率是随机变量，概率是它的依概率极限]。
  它解释了为什么可以用大量重复试验的频率估计概率，也解释了“概率是客观规律，不依赖某一次试验”。
]

#thm("Khinchin 大数定律（独立同分布，一阶矩存在）")[
  设随机变量序列 ${X_n, n>=1}$ 独立同分布，期望存在：
  $ op("E")(X_i) = mu quad ("不要求方差存在"), $
  则
  $ overline(X)_n = frac(1,n) sum_(i=1)^n X_i arrow.r.double^p mu. $
]

#note("Khinchin vs Chebyshev")[
  Khinchin 的条件更弱（只要求 $op("E")|X_i|<oo$），结论相同；但证明不能用 Chebyshev，需要特征函数 / 截尾法，课件只给结论。
  例：Pareto 分布、$t$ 分布（自由度小时）方差可能不存在，但只要期望存在，样本均值仍依概率收敛到期望。
  #key[有方差用 Chebyshev 最快；没有方差但有期望用 Khinchin。]
]

#method("大数定律应用：Monte Carlo 方法")[
  #strong[目标]：计算积分 $J = integral_a^b g(x) dif x$。

  + #strong[均匀采样]：取 $X ~ U(a,b)$，则
    $ op("E")g(X) = frac(1,b-a) integral_a^b g(x) dif x = frac(J,b-a), $
    故 $J = (b-a) op("E")g(X)$。取 $X_1,dots,X_n$ iid $U(a,b)$，由大数定律
    $ frac(1,n) sum_(i=1)^n g(X_i) arrow.r.double^p op("E")g(X), $
    因此
    $ hat(J) = (b-a) dot frac(1,n) sum_(i=1)^n g(X_i) arrow.r.double^p J. $
  + #strong[一般（重要性采样）]：选一个在积分区域上为正的概率密度 $f(x)$，则
    $ J = integral g(x) dif x = integral frac(g(x),f(x)) f(x) dif x = op("E")[frac(g(X),f(X))], quad X ~ f. $
    取 $X_i$ iid 密度 $f$，则
    $ hat(J) = frac(1,n) sum_(i=1)^n frac(g(X_i),f(X_i)) arrow.r.double^p J. $
    若取 $f$ 与 $|g|$ 形状接近，可显著降低方差（重要抽样）。
  + #strong[估计概率]：$P(A)=op("E")1_A(X)$，用频率 $frac(1,n)sum 1_A(X_i)$ 估计。
  + #strong[误差]：Monte Carlo 估计的标准差量级为 $O(1\/sqrt(n))$；要误差减半，样本量需变为 4 倍（除非减小方差）。
]

#example("Monte Carlo 计算积分")[
  #strong[题目]：用 Monte Carlo 方法估计积分 $J=integral_0^1 "e"^(x^2) dif x$，写出估计量并说明相合性与误差量级。

  $J = integral_0^1 "e"^(x^2) dif x$ 无初等原函数。取 $X~U(0,1)$，则 $J=op("E")"e"^(X^2)$。
  用 $n$ 个独立均匀样本，
  $ hat(J)_n = frac(1,n) sum_(i=1)^n "e"^(X_i^2) arrow.r.double^p J. $
  由中心极限定理还可给出近似误差：$hat(J)_n approx N(J, "Var"("e"^(X^2))\/n)$。
  这说明 MC 方法不需要知道 $g$ 的原函数，只需要能抽样、能算函数值；代价是收敛速度只有 $1\/sqrt(n)$。
]

#extend("从弱大数定律到强大数定律")[
  课件中的 Chebyshev、Bernoulli、Khinchin 大数定律都是#strong[弱大数定律]（依概率收敛）。
  Kolmogorov 强大数定律指出：若 $X_i$ 独立同分布且 $op("E")|X_1|<oo$，则
  $ overline(X)_n arrow.r.double^("a.s.") mu. $
  强大数定律是概率论极限理论的核心定理之一；它保证了几乎每条样本路径的频率都稳定到概率。
  在统计中，大数定律还保证了经验分布函数 $F_n(x) ->^p F(x)$、矩估计的相合性、以及用样本矩替换总体矩的合理性（见第五、六章）。
]

== 中心极限定理

#insight("为什么正态分布无处不在")[
  1833 年法国数学家棣莫弗在研究赌博问题时首次发现正态密度；高斯在研究测量误差时将其发扬光大。
  其核心机制：若一个随机变量由#hl[大量相互独立的随机因素叠加]而成，且每个因素对总和的贡献都很小，则总和近似服从正态分布。
  这类“和的分布收敛到正态”的定理统称为#strong[中心极限定理]；它解释了为什么测量误差、身高、考试成绩等大量现象近似正态。
]

#thm("De Moivre–Laplace 中心极限定理（二项分布）")[
  设 $S_n ~ B(n,p)$，$q=1-p$，则
  $ frac(S_n - n p, sqrt(n p q)) arrow.r.double^d N(0,1). $
  即 $n$ 充分大时
  $ S_n approx N(n p, n p q). $
]

#thm("Levy–Lindberg 中心极限定理（独立同分布）")[
  设随机变量序列 ${X_n, n>=1}$ 独立同分布，期望和方差存在：
  $ op("E")(X_i)=mu, quad op("Var")(X_i)=sigma^2 in (0,oo). $
  记 $overline(X)_n = frac(1,n) sum_(i=1)^n X_i$，定义
  $ U_n = frac(sum_(i=1)^n (X_i - mu), sqrt(n) sigma) = sqrt(n) frac(overline(X)_n - mu, sigma), $
  则
  $ U_n arrow.r.double^d N(0,1). $
  等价地，$n$ 充分大时
  $ overline(X)_n approx N(mu, frac(sigma^2,n)), $
  或
  $ sum_(i=1)^n X_i approx N(n mu, n sigma^2). $
]

#note("Levy–Lindberg 定理的三个要素")[
  + #hl[独立同分布]：保证和的每一项地位相同、方差可加；
  + #hl[方差有限且非零]：$0<sigma^2<oo$；极限分布的方差是 $sigma^2$，不是 1（标准化后才是 1）；
  + #hl[标准化]：减均值再除标准差；写 $sqrt(n)(overline(X)-mu)\/sigma$，不要漏掉 $sqrt(n)$。
  #key[区别：大数定律给 $overline(X)_n ->p mu$；中心极限定理给 $sqrt(n)(overline(X)_n-mu) ->d N(0,sigma^2)$. 后者说明误差 $overline(X)_n-mu$ 的量级是 $sigma\/sqrt(n)$.]
]

#thm("Lyapunov 中心极限定理（独立不同分布）")[
  设 $X_1,X_2,dots$ 相互独立，期望和方差存在：
  $ op("E")(X_i)=mu_i, quad op("Var")(X_i)=sigma_i^2, quad B_n^2 = sum_(i=1)^n sigma_i^2. $
  若存在 $delta>0$，使得
  $ frac(1, B_n^(2+delta)) sum_(i=1)^n op("E")|X_i - mu_i|^(2+delta) -> 0, $
  则
  $ Z_n = frac(sum_(i=1)^n (X_i - mu_i), B_n) arrow.r.double^d N(0,1). $
]

#thm("Lindeberg–Feller 中心极限定理（独立不同分布）")[
  设 $X_1,X_2,dots$ 相互独立，$op("E")X_i=mu_i$，$op("Var")X_i=sigma_i^2<oo$，$B_n^2=sum_(i=1)^n sigma_i^2$。

  #strong[Lindeberg 条件]：对任意 $tau>0$，
  $ lim_(n->oo) frac(1,B_n^2) sum_(i=1)^n integral_(|x-mu_i|>tau B_n) (x-mu_i)^2 dif F_i(x) = 0. $
  在 Lindeberg 条件下，
  $ Z_n = frac(sum_(i=1)^n (X_i-mu_i), B_n) arrow.r.double^d N(0,1). $

  #strong[Feller 条件]：$lim_(n->oo) max_(1<=k<=n) frac(sigma_k^2, B_n^2) = 0$。
  Lindeberg 条件是充分条件，但不是必要条件；#hl[Lindeberg 条件 + Feller 条件合起来是中心极限定理成立的充要条件]（在独立、方差有限的框架下）。
]

#note("Lyapunov 与 Lindeberg 的关系")[
  Lyapunov 条件通过 $2+delta$ 阶绝对矩控制尾部，通常比 Lindeberg 条件更容易验证（若 $2+delta$ 阶矩存在）。
  两者都表达同一件事：#hl[没有任何一项的方差（或高阶矩）在总方差中占主导]；若某一项方差占比不趋于 0，和就不可能趋于正态（Feller 条件失败）。
  对独立同分布情形，Lyapunov / Lindeberg 条件自动满足（只要 $0<sigma^2<oo$），退化回 Levy–Lindberg 定理。
]

=== 二项分布的正态逼近与连续性修正

#thm("二项分布正态逼近公式（课件推论 3.2）")[
  设 $S_n ~ B(n,p)$，$q=1-p$；当 $n$ 充分大且 $n p >= 5, n q >= 5$ 时，对整数 $j,k$：
  $ P(S_n = k) approx Phi(frac(k+0.5-n p, sqrt(n p q))) - Phi(frac(k-0.5-n p, sqrt(n p q))); $
  $ P(S_n <= k) = P(S_n <= k+0.5) approx Phi(frac(k+0.5-n p, sqrt(n p q))); $
  $ P(S_n >= k) = P(S_n >= k-0.5) approx Phi(-frac(k-0.5-n p, sqrt(n p q))) = 1 - Phi(frac(k-0.5-n p, sqrt(n p q))); $
  $ P(j <= S_n <= k) approx Phi(frac(k+0.5-n p, sqrt(n p q))) - Phi(frac(j-0.5-n p, sqrt(n p q))). $
]

#insight("为什么是 ±0.5")[
  二项分布是离散的：$P(S_n=k)$ 对应整点 $k$ 的质量；正态分布是连续的，单个点概率为 0。
  把整点 $k$ 看成一个宽度为 1 的小区间 $[k-0.5, k+0.5]$，用正态曲线下这块面积近似概率，就得到#hl[连续性修正]。
  不修正也能用，但在 $n$ 不够大或尾部概率较小时误差明显；考试中凡离散变量用连续分布近似，优先写修正。
]

#warn("正态逼近的适用条件")[
  + 必须检查 $n p$ 与 $n q$ 都不太小（课件给 $>=5$）；$p$ 接近 0 或 1 时二项分布右偏 / 左偏，正态逼近差，应改用泊松逼近（$n$ 大、$p$ 小、$n p$ 适中）。
  + 连续性修正的符号：#key[$P(S_n>=k)$ 用 $k-0.5$；$P(S_n<=k)$ 用 $k+0.5$]；不要弄反。
  + $P(S_n=k)$ 用两个分布函数之差，不要直接写 $Phi(frac(k-n p,sqrt(n p q)))$。
  + 标准化时标准差是 $sqrt(n p q)$，不是 $n p q$。
]

#method("中心极限定理解题四步")[
  + #strong[识别独立和]：把题中的随机变量写成 $S_n = sum X_i$（或 $overline(X)_n$），确认 $X_i$ 独立（同分布或不同分布）。
  + #strong[算均值方差]：$mu_S = sum mu_i$，$sigma_S^2 = sum sigma_i^2$；同分布时 $n mu$ 与 $n sigma^2$。
  + #strong[标准化]：$Z = frac(S_n - mu_S, sigma_S)$（或 $frac(overline(X)_n-mu, sigma\/sqrt(n))$），写成 $N(0,1)$。
  + #strong[查表 / 反解]：用 $Phi$ 表；离散变量加连续性修正；题目问“至少多少”时对不等式反解并取整。
]

#example("例 3.7：新药有效率")[
  #strong[题目]：某药对贫血患者治疗有效率为 80%，药监部门准备对 100 个患者进行试验，若至少 75 人有效就批准生产。求该药被批准的概率。

  #strong[解]：设 $S_n$ 为 100 人中用药有效的人数，则 $S_n ~ B(100,0.8)$。
  $n p = 80 >= 5$，$n q = 20 >= 5$，可用正态逼近：
  $ P(S_n >= 75) approx Phi(-frac(74.5 - 80, sqrt(80 times 0.2))) = Phi(frac(5.5, 4)) = Phi(1.375) approx 0.9154 approx 0.92. $
  即该药被批准的概率约为 92%。
]

#example("供电问题：需要多少千瓦电力")[
  #strong[题目]：某车间有 200 台车床，生产期间每台车床开工率为 0.6，各车床工作相互独立，开工时每台需电力 1 千瓦。
  问应供应多少千瓦电力，才能以 99.9% 的概率保证车间不会因供电不足而影响生产？

  #strong[解]：设 $X$ 为某时刻开工的车床数，则 $X ~ B(200,0.6)$，$n p=120$，$sqrt(n p q)=sqrt(48) approx 6.928$。
  设供应 $N$ 千瓦，需 $P(X<=N) >= 0.999$。加连续性修正：
  $ P(X<=N) approx Phi(frac(N+0.5-120, sqrt(48))) >= 0.999. $
  查表 $Phi(3.09) approx 0.9990$（课件取 $3.1$），令
  $ frac(N+0.5-120, sqrt(48)) >= 3.09, $
  得 $N >= 120 - 0.5 + 3.09 times 6.928 approx 140.91$，故取 $N=141$ 即可（课件取 $N=142$ 更保守；按无连续性修正 $(N-120)\/sqrt(48)>=3.1$ 也得 $N>=142$）。
  因此供应约 141–142 千瓦电力可以满足要求。
  #key[结论：离散“至少多少”题，先写连续性修正，再解不等式，最后取整数并回代检查。]
]

#example("数值分析中的误差分析")[
  #strong[题目]：计算机按四舍五入原则对小数点后第一位进行舍入，设每次舍入误差服从 $[-0.5,0.5]$ 上的均匀分布。
  若一次试验中进行了 100 次计算，求平均误差落在区间 $[-3\/sqrt(20), 3\/sqrt(20)]$ 中的概率。

  #strong[解]：设 $X_1,dots,X_100$ 为每次计算的误差，则 iid $U(-0.5,0.5)$，
  $ mu = op("E")X_i = 0, quad sigma^2 = op("Var")X_i = frac((1)^2,12) = frac(1,12). $
  平均误差 $overline(X)_100$ 的均值 0，标准差
  $ sigma\/sqrt(100) = frac(1,sqrt(12) times 10) = frac(1,sqrt(1200)) approx 0.0289. $
  由中心极限定理，
  $ overline(X)_100 approx N(0, 1\/1200). $
  所求概率为
  $ P(|overline(X)_100| <= frac(3,sqrt(20))) approx 2 Phi(frac(3\/sqrt(20), 1\/sqrt(1200))) - 1 = 2 Phi(3 sqrt(60)) - 1 approx 1. $
  因为 $3\/sqrt(20) approx 0.6708$ 约为 23 个标准差，区间非常宽，概率几乎为 1。
  #key[注意区分“平均误差”和“总误差”：若是 100 次误差之和，标准差为 $sqrt(100\/12)=2.887$，同区间概率约为 $2Phi(0.232)-1 approx 0.18$。做题先看清是平均还是总和。]
]

#example("保险公司盈亏概率")[
  #strong[题目]：一家保险公司有 10,000 人参加保险，每人每年付 12 元保险费；一年内一个人死亡的概率为 0.006，死亡者家属可领到 1000 元赔偿。
  求：(1) 保险公司亏本的概率；(2) 保险公司一年利润不少于 40,000 元、60,000 元的概率各是多少？

  #strong[解]：第 $i$ 个人给公司贡献的利润 $X_i$ 为
  $ P(X_i=12)=0.994, quad P(X_i=-1000)=0.006. $
  故
  $ mu = op("E")X_i = 12 times 0.994 - 1000 times 0.006 = 5.928, $
  $ op("E")(X_i^2)=144 times 0.994 + 1000^2 times 0.006 = 6143.136, $
  $ sigma^2 = 6143.136 - 5.928^2 approx 6108.0, quad sigma approx 78.15. $
  总利润 $S_n=sum_(i=1)^10000 X_i$，$n mu = 59280$，$sqrt(n) sigma approx 7815.3$。

  (1) 亏本即 $S_n<0$，标准化并加连续性修正：
  $ P(S_n<0) approx P(Z <= frac(-0.5-59280, 7815.3)) = Phi(-7.58) approx 0. $
  几乎不可能亏本。

  (2) $P(S_n>=40000)$：
  $ P(S_n>=39999.5) approx 1 - Phi(frac(39999.5-59280, 7815.3)) = 1-Phi(-2.467) = Phi(2.467) approx 0.9932. $
  $P(S_n>=60000)$：
  $ P(S_n>=59999.5) approx 1 - Phi(frac(59999.5-59280, 7815.3)) = 1-Phi(0.092) approx 0.4633. $
  所以利润不少于 40,000 元的概率约 99.3%，不少于 60,000 元的概率约 46.3%。
]

#example("课堂练习：平方和的渐近分布")[
  #strong[题目]：设 $X_1,dots,X_n$ 独立同分布，$op("E")X^k=mu_k$（$k=1,2,3,4$）存在，且 $mu_4-mu_2^2>0$。
  当 $n$ 充分大时，随机变量 $Y_n=frac(1,n)sum_(i=1)^n X_i^2$ 的近似分布是什么？

  #strong[解]：令 $Z_i=X_i^2$，则 $Z_i$ iid，
  $ op("E")Z_i = mu_2, quad op("Var")Z_i = op("E")X_i^4 - (op("E")X_i^2)^2 = mu_4 - mu_2^2 > 0. $
  由 Levy–Lindberg 中心极限定理，
  $ frac(Y_n - mu_2, sqrt((mu_4-mu_2^2)\/n)) arrow.r.double^d N(0,1), $
  即 $n$ 充分大时
  $ Y_n approx N(mu_2, frac(mu_4-mu_2^2,n)). $
  注意：$Y_n$ 是样本二阶原点矩 $A_2$，它依概率收敛到 $mu_2$（大数定律），而标准化后的波动由 CLT 给出。
]

#example("课堂练习：均匀分布最大值依概率收敛")[
  #strong[题目]：设 $X_1,dots,X_n$ 独立同分布，$X_i ~ U(0,theta)$。证明 $M_n=max{X_1,dots,X_n} arrow.r.double^p theta$。

  #strong[证]：$M_n$ 的分布函数为（$0<x<theta$）
  $ F_(M_n)(x) = P(M_n<=x) = P(X_1<=x,dots,X_n<=x) = (frac(x,theta))^n. $
  对任意 $epsilon>0$（取 $epsilon<theta$），
  $ P(|M_n-theta|>=epsilon) = P(M_n<=theta-epsilon) = (frac(theta-epsilon,theta))^n = (1-frac(epsilon,theta))^n -> 0 quad (n->oo). $
  故 $M_n ->^p theta$。
  进一步，$op("E")M_n = frac(n theta,n+1) -> theta$，估计是无偏的渐近；但 $M_n$ 本身有偏，$frac(n+1,n)M_n$ 才是无偏估计（见第六章）。
]

== 本章总结与题型对照

#table(
  columns: (1.3fr, 1.5fr, 1.8fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题型], [识别信号], [固定动作]),
  [判断收敛方式], [给出 $X_n$ 与 $X$ 的分布或定义], [分别验证 a.s. / p / d；记住 a.s.⇒p⇒d],
  [证明样本均值相合], [“证明 $overline(X)_n ->p mu$”], [算 $op("E")overline(X)$、$op("Var")overline(X)$，用 Chebyshev],
  [频率估计概率], [$n_A\/n$、$n$ 次独立试验], [Bernoulli 大数定律；样本量/误差界],
  [积分 / 概率的 MC 估计], [无原函数、随机采样], [写成 $op("E")g(X)$，用样本均值；方差 $O(1\/n)$],
  [二项概率近似], [$B(n,p)$，$n$ 大，$n p,n q>=5$], [连续性修正 + 标准化 + $Phi$ 表],
  [独立不同分布的和], [$X_i$ 分布不同、$B_n^2=sum sigma_i^2$], [验证 Lyapunov / Lindeberg；用 $B_n$ 标准化],
  [样本均值近似分布], [“近似分布是什么”], [CLT：$overline(X)_n approx N(mu,sigma^2\/n)$；注意 $sqrt(n)$],
)

#exam("考前必背")[
  + #hl[Chebyshev 大数定律]：iid，$op("E")X=mu$，$op("Var")X=sigma^2$，则 $overline(X)_n ->p mu$；证明核心 $op("Var")(overline(X)_n)=sigma^2\/n$。
  + #hl[Bernoulli 大数定律]：$n_A\/n ->p p$，即频率稳定到概率。
  + #hl[Khinchin 大数定律]：iid，只需 $op("E")|X|<oo$，$overline(X)_n ->p mu$。
  + #hl[Levy–Lindberg CLT]：iid，$op("E")X=mu$，$op("Var")X=sigma^2$，则 $sqrt(n)(overline(X)_n-mu)\/sigma ->d N(0,1)$。
  + #hl[二项正态逼近]：$n p,n q>=5$ 时 $S_n approx N(n p,n p q)$，离散概率加 $±0.5$ 连续性修正。
  + #hl[收敛关系]：a.s. ⇒ 依概率 ⇒ 依分布；依分布 + 极限为常数 ⇔ 依概率。
]

#selfcheck[
  + 几乎处处收敛、依概率收敛、依分布收敛三者关系如何？
  + Chebyshev 大数定律的条件与结论是什么？证明核心是哪一步？
  + 二项分布 $S_n~B(n,p)$ 用正态逼近 $P(S_n<=k)$ 时，连续性修正如何写？
  + 设 $X_i$ iid，$op("Var")X_i=9$，$n=100$，用 CLT 近似 $P(|overline(X)-mu|<0.6)$。
  + 大数定律与中心极限定理分别回答什么问题？为什么说一个管位置、一个管形状？
]
