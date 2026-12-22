#import "template.typ": *

= 第五章 统计量及抽样分布

#chguide(
  [从样本到统计量；三大分布与正态总体的抽样定理。],
  [总体与样本 $->$ 统计量 / 次序统计量 $->$ $chi^2,t,F$ 三大分布 $->$ 单总体 / 两总体抽样定理],
  [必算：统计量计算、三大分布识别、分位数换算；必证：抽样定理与 $overline(X),S^2$ 独立性；理解：经验分布、Glivenko–Cantelli、UMVUE 铺垫],
  [第二至四章；正态分布、Gamma 分布、$chi^2$ 分布],
  [统计量不能含未知参数；三大分布都是标准正态的三种组合],
)

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：从“概率论”过渡到“数理统计”。统计问题总是通过#hl[样本]推断#hl[总体]：
    先把样本加工成#hl[统计量]（不含未知参数），再研究统计量的分布（#hl[抽样分布]）。
    本章的三大分布 $chi^2$、$t$、$F$ 全部由标准正态构造；正态总体的抽样定理则是第六章区间估计、假设检验的“发动机”。
    核心提醒：#key[统计量的分布依赖于总体分布和样本量，但统计量的表达式不能含未知参数]。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.7fr, 0.6fr, 2.1fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [总体、样本、简单随机抽样], [★★], [概念辨析、iid 判断],
    [经验分布函数], [★], [定义、性质、Glivenko–Cantelli],
    [统计量与常用统计量], [★★★], [$overline(X),S^2,A_k,B_k$ 的计算与性质],
    [次序统计量], [★★], [最大 / 最小分布、密度],
    [$chi^2$ 分布], [★★★], [定义、可加性、期望方差、上分位数],
    [$t$ 分布], [★★★], [构造、对称性、极限、分位数],
    [$F$ 分布], [★★★], [构造、倒数、分位数换算、期望],
    [正态总体抽样定理], [★★★], [$overline(X)$、$S^2$ 的分布与独立性],
    [两正态总体抽样定理], [★★★], [方差比 $F$、均值差 $t$],
  )
]

#insight("本章一句话")[
  三大分布不是凭空来的，而是#hl[标准正态的三种组合]：
  $ chi^2(n) = sum_(i=1)^n Z_i^2, quad t(n) = frac(Z, sqrt(Y\/n)), quad F(m,n) = frac(Y_1\/m, Y_2\/n), $
  其中 $Z ~ N(0,1)$，$Y,Y_1,Y_2 ~ chi^2$ 且相互独立（$Y_1,Y_2$ 独立）。
  看到“正态样本的均值 / 方差 / 比值”，就往这三个构造上靠。
]

== 总体与样本

#defn("总体与个体")[
  一个统计问题总有明确的研究对象。
  + #strong[总体（population）]：研究对象的全体；
  + #strong[个体（individual）]：总体中每个成员；
  + 实际问题中，人们关注总体的某一项（或几项）指标，目标是研究该指标的分布 / 模型，因此也把该指标称为#strong[总体]。

  总体 $X$ 有#hl[双重含义]：
  + 研究对象全体（实体总体）；
  + 这些对象的某个指标 $X$（等价地，其分布函数 $F(x)$，数字总体）。
  例：国产轿车每公里耗油量、某批灯泡的寿命、抛硬币试验正面是否出现。
]

#defn("样本与样本容量")[
  总体分布一般未知，或只知道分布包含未知参数。为推断总体分布及各种特征，按一定规则从总体中抽取若干个体进行观察试验，以获得有关总体的信息，这一过程称为#strong[抽样]。
  + 所抽取的部分个体称为#strong[样本]；
  + 样本中所包含的个体数目称为#strong[样本容量]，记作 $n$。
  样本通常用大写随机变量 $X_1,dots,X_n$ 表示，观测后的具体数值用小写 $x_1,dots,x_n$ 表示。
]

#defn("简单随机抽样")[
  在#hl[相同条件下]，对总体进行 $n$ 次#hl[独立重复]抽样，结果记为 $X_1,dots,X_n$，称为#strong[简单随机抽样]。
  特点：
  + #strong[代表性]：每个样本 $X_i$ 与总体 $X$ 同分布；
  + #strong[独立性]：试验独立进行，即随机变量 $X_1,dots,X_n$ 相互独立。

  因此简单随机样本 $X_1,dots,X_n$ 是#hl[独立同分布（i.i.d.）]的随机变量列；若总体分布为 $F(x)$，称样本来自总体 $F$。
]

#note("“搅拌均匀，舀一勺尝尝”")[
  生活中有放回抽样（每次独立）可近似为 iid；不放回抽样当总体容量 $N$ 远大于样本量 $n$ 时也可近似看作 iid。
  若 $N$ 不大且不放回，各样本次品数服从超几何分布而不是二项分布；考试中“简单随机样本”默认 iid。
  样本容量 $n$ 与总体容量 $N$ 的关系：只要样本“代表性强、独立”，$N$ 很大时并不要求 $n$ 与 $N$ 同比例增大。
]

#defn("经验分布函数")[
  设 $X_1,dots,X_n$ 是来自总体 $F$ 的样本，定义
  $ F_n(x) = frac(1,n) \# {i: X_i <= x} = frac(1,n) sum_(i=1)^n 1_({X_i<=x}), quad x in RR. $
  称 $F_n(x)$ 为#strong[经验分布函数]。
]

#thm("经验分布函数的性质")[
  + 对每个样本观测值，$F_n(x)$ 是 $x$ 的#hl[非降、右连续]阶梯函数，只在样本点处跳跃，跳跃高度为 $1\/n$ 的整数倍；
  + 对固定 $x$，$n F_n(x) ~ B(n, F(x))$（把 $1_({X_i<=x})$ 看成 Bernoulli 试验）；
  + 由 Khinchin 大数定律，
    $ F_n(x) arrow.r.double^p P(X<=x) = F(x) quad (n->oo); $
  + #strong[Glivenko–Cantelli 定理]：
    $ P(lim_(n->oo) sup_(-oo<x<oo) |F_n(x)-F(x)| = 0) = 1. $
    （一致收敛：以概率 1，经验分布函数在整个实轴上一致逼近总体分布函数。）
]

#note("经验分布函数是统计量吗？")[
  是。$F_n(x)$ 只由样本值 $X_1,dots,X_n$ 决定，不含任何未知参数；它是总体分布函数 $F(x)$ 的一个非参数估计。
  直观：$F_n(x)$ 就是“样本中小于等于 $x$ 的比例”；由大数定律它稳定到 $P(X<=x)$。
  #key[注意：$F_n$ 是右连续阶梯函数，不是连续分布函数；但它满足分布函数的三条基本性质。]
]

== 统计量

#defn("统计量")[
  设 $X_1,dots,X_n$ 是来自总体 $X$ 的一个样本，$T(X_1,dots,X_n)$ 是样本的函数。
  若 $T$ 的表达式中#hl[不含任何未知参数]，则称 $T(X_1,dots,X_n)$ 为#strong[统计量]。
  统计量是样本的函数，因而本身是随机变量；观测后代入具体样本值得到的数称为#strong[观测值]（估计值）。
]

#note("“加工”样本")[
  统计量把样本中所含的某方面信息集中起来。例如：
  + 样本均值 $overline(X)$ 集中了“位置”信息；
  + 样本方差 $S^2$ 集中了“波动”信息；
  + 样本最大值 $X_((n))$ 集中了“上界”信息。
  #key[含有未知参数就不是统计量]：例如 $sum (X_i-mu)^2$ 当 $mu$ 未知时不是统计量；$frac(1,n)sum (X_i-overline(X))^2$ 是统计量。
]

#defn("常用统计量")[
  设 $X_1,dots,X_n$ 是来自总体 $X$ 的简单随机样本。
  + #strong[样本均值]：$overline(X) = frac(1,n) sum_(i=1)^n X_i$；
  + #strong[样本方差]：$S^2 = frac(1,n-1) sum_(i=1)^n (X_i - overline(X))^2$；
  + #strong[样本标准差]：$S = sqrt(S^2)$；
  + #strong[样本变异系数]：$C V = frac(S, overline(X))$；
  + #strong[样本 $k$ 阶原点矩]：$A_k = frac(1,n) sum_(i=1)^n X_i^k$；
  + #strong[样本 $k$ 阶中心矩]：$B_k = frac(1,n) sum_(i=1)^n (X_i - overline(X))^k$。
]

#note("为什么样本方差分母是 n−1？")[
  $S^2$ 用 $n-1$ 而不是 $n$，是为了#hl[无偏性]：若 $op("E")X=mu$，$op("Var")X=sigma^2$，则
  $ op("E")(S^2) = sigma^2. $
  而二阶样本中心矩 $B_2 = frac(1,n)sum (X_i-overline(X))^2 = frac(n-1,n)S^2$ 的期望是 $frac(n-1,n)sigma^2$，是有偏的。
  #key[第六章的矩估计给 $B_2$，无偏估计给 $S^2$；两者只差一个系数，考试常考。]
]

#thm("样本矩的相合性（主要结论）")[
  设 $X_1,dots,X_n$ 是来自总体 $X$ 的样本，$op("E")X=mu$，$op("Var")X=sigma^2$，$n->oo$。若相应总体矩存在，则
  $ A_k arrow.r.double^p op("E")(X^k) quad ("样本" k "阶原点矩是总体" k "阶原点矩的相合估计"), $
  $ B_k arrow.r.double^p op("E")(X-mu)^k quad ("样本" k "阶中心矩是总体" k "阶中心矩的相合估计"), $
  $ frac(S, overline(X)) arrow.r.double^p frac(sqrt(op("Var")(X)), op("E")(X)) = frac(sigma,mu) quad (mu != 0). $
]

#strong[理由]：由 Khinchin 大数定律，$A_k = frac(1,n)sum X_i^k ->p op("E")X^k$；$B_k$ 与总体中心矩的差可拆成 $A_j$ 的组合，连续映射保持依概率收敛；$C V$ 由连续映射（$overline(X)->p mu$，$S^2->p sigma^2$）得到。
#key[相合性只要求样本量趋于无穷；它不保证无偏，也不保证对每个样本都准确。]

#defn("次序统计量")[
  设 $X_1,dots,X_n$ 是样本，将其按从小到大排列：
  $ X_((1)) <= X_((2)) <= dots <= X_((n)). $
  称 $X_((k))$ 为第 $k$ 个#strong[次序统计量]；特别地，
  $ X_((1)) = min_(1<=i<=n) X_i, quad X_((n)) = max_(1<=i<=n) X_i. $
  次序统计量也是统计量（只由样本决定，不含未知参数）。
]

#thm("最小、最大次序统计量的分布")[
  设总体分布函数为 $F(x)$，样本 iid。

  + 最大值 $X_((n))$：
    $ F_((n))(x) = P(X_((n))<=x) = P(X_1<=x,dots,X_n<=x) = [F(x)]^n. $
    若总体连续、密度为 $f$，则
    $ f_((n))(x) = n [F(x)]^(n-1) f(x). $
  + 最小值 $X_((1))$：
    $ F_((1))(x) = 1 - P(X_((1))>x) = 1 - [1-F(x)]^n. $
    若总体连续、密度为 $f$，则
    $ f_((1))(x) = n [1-F(x)]^(n-1) f(x). $
]

#note("一般第 k 个次序统计量的密度（扩展）")[
  若总体连续、密度 $f$、分布 $F$，则 $X_((k))$ 的密度为
  $ f_((k))(x) = frac(n!,{(k-1)!(n-k)!}) [F(x)]^(k-1) [1-F(x)]^(n-k) f(x). $
  推导：$x$ 附近恰有 1 个样本、比 $x$ 小的有 $k-1$ 个、比 $x$ 大的有 $n-k$ 个，多项分布乘 $f(x)$。
  最小 / 最大是 $k=1$、$k=n$ 的特例。第六、七章还会用次序统计量构造无偏估计。
]

#method("统计量计算：先化简，再代数")[
  + #strong[均值]：$overline(X)=frac(1,n)sum X_i$，线性性质。
  + #strong[方差]：先算 $sum(X_i-overline(X))^2 = sum X_i^2 - n overline(X)^2$，再除以 $n-1$。
  + #strong[原点矩 / 中心矩]：$A_k=frac(1,n)sum X_i^k$；$B_k=frac(1,n)sum (X_i-overline(X))^k$；$B_1=0$。
  + #strong[关系]：$B_2=frac(n-1,n)S^2$；$A_2=B_2+overline(X)^2$。
  + #strong[次序统计量]：最大 / 最小先写分布函数（相互独立事件的交 / 补），再求导得密度。
]

#example("由样本值计算常用统计量")[
  #strong[题目]：设某样本观测值为 $2,4,4,5,9$，$n=5$。计算 $overline(X), S^2, A_2, B_2, X_((1)), X_((5))$。

  #strong[解]：
  $ overline(X) = frac(2+4+4+5+9,5) = frac(24,5) = 4.8. $
  $ sum X_i^2 = 4+16+16+25+81 = 142, quad sum(X_i-overline(X))^2 = 142 - 5 times 4.8^2 = 142 - 115.2 = 26.8. $
  故
  $ S^2 = frac(26.8,4) = 6.7, quad A_2 = frac(142,5) = 28.4, quad B_2 = frac(26.8,5) = 5.36. $
  验证：$B_2 = frac(4,5)S^2 = frac(4,5) times 6.7 = 5.36$；$A_2 = B_2 + overline(X)^2 = 5.36 + 23.04 = 28.4$。
  次序统计量：$X_((1))=2$，$X_((5))=9$。
]

#example("正态总体样本方差的期望")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $N(mu,sigma^2)$。证明 $S^2$ 是 $sigma^2$ 的无偏估计。

  #strong[证]：$sum (X_i-overline(X))^2 = sum(X_i-mu)^2 - n(overline(X)-mu)^2$。
  令 $Y_i=X_i-mu ~ N(0,sigma^2)$，则 $sum (Y_i\/sigma)^2 ~ chi^2(n)$，$sqrt(n)(overline(X)-mu)\/sigma ~ N(0,1)$。
  故
  $ op("E") sum(X_i-overline(X))^2 = n sigma^2 - n dot frac(sigma^2,n) = (n-1)sigma^2, $
  从而 $op("E")S^2 = sigma^2$。
  #key[也可以更一般地：任意总体只要二阶矩存在，$op("E")S^2=sigma^2$；见第六章无偏性证明。]
]

#example("均匀总体最大值 / 最小值的分布")[
  #strong[题目]：设 $X_1,dots,X_n$ iid $U(0,theta)$，$theta>0$。求 $X_((n))$、$X_((1))$ 的密度与期望。

  #strong[解]：$F(x)=x\/theta$（$0<x<theta$），$f(x)=1\/theta$。故对 $0<x<theta$：
  $ f_((n))(x) = n (frac(x,theta))^(n-1) frac(1,theta) = frac(n x^(n-1),theta^n), quad
    f_((1))(x) = n (1-frac(x,theta))^(n-1) frac(1,theta) = frac(n(theta-x)^(n-1),theta^n). $
  期望：
  $ op("E")X_((n)) = integral_0^theta x frac(n x^(n-1),theta^n) dif x = frac(n, n+1) theta, quad
    op("E")X_((1)) = frac(theta, n+1). $
  二者都是 $theta$ 的相合估计（$n->oo$ 时分别趋于 $theta$ 与 0），但 $X_((n))$ 有偏；$frac(n+1,n)X_((n))$ 才无偏。
]

== 统计三大分布

=== χ² 分布

#defn("χ² 分布")[
  设 $n$ 为正整数。称随机变量 $chi^2$ 服从自由度为 $n$ 的#strong[$chi^2$ 分布]，记作 $chi^2 ~ chi^2(n)$，若其密度为
  $ f(x) = cases(
    frac(1, 2^(n\/2) Gamma(n\/2)) x^(n\/2-1) "e"^(-x\/2), & quad x > 0,
    0, & quad x <= 0.
  ) $
  即 $chi^2(n) ~ Gamma(n\/2, 1\/2)$（速率参数 $beta=1\/2$）。自由度 $n$ 是唯一的参数。
]

#thm("χ² 分布的构造与性质")[
  + #strong[构造]：设 $X_1,dots,X_n$ iid $N(0,1)$，则
    $ X = sum_(i=1)^n X_i^2 ~ chi^2(n). $
  + #strong[可加性]：若 $Y_1 ~ chi^2(n_1)$，$Y_2 ~ chi^2(n_2)$ 且独立，则
    $ Y_1 + Y_2 ~ chi^2(n_1+n_2). $
  + #strong[分解（反之）]：若 $Y ~ chi^2(n)$，则 $Y$ 可以分解为 $n$ 个相互独立的标准正态随机变量的平方和。
  + #strong[数字特征]：若 $Y ~ chi^2(n)$，则
    $ op("E")(Y) = n, quad op("Var")(Y) = 2n. $
  + 密度图形：$n=1$ 时在 0 附近爆炸，$n>=2$ 时单峰，众数 $n-2$（$n>=2$）；右偏，随着 $n$ 增大趋于对称、近似正态。
]

#strong[证明数字特征]：由可加性，$Y = sum_(i=1)^n X_i^2$，$X_i ~ N(0,1)$ 独立。
$op("E")X_i^2=1$；$op("E")X_i^4=3$（标准正态四阶矩），故
$ op("Var")(X_i^2) = op("E")X_i^4 - (op("E")X_i^2)^2 = 3-1 = 2. $
于是 $op("E")Y = n$，$op("Var")Y = 2n$。

#note("χ² 分布的上分位数")[
  对给定 $alpha in (0,1)$，称满足
  $ P(chi^2 > chi^2_alpha(n)) = alpha $
  的点 $chi^2_alpha(n)$ 为 $chi^2(n)$ 分布的#strong[$alpha$ 上分位数]（上侧分位数）。
  注意：$chi^2$ 分布不对称，$chi^2_(1-alpha)(n) != -chi^2_alpha(n)$，查表时直接按 $alpha$ 查右尾。
  常用：$chi^2_(0.025)(18)=31.53$，$chi^2_(0.975)(18)=8.231$；$chi^2_(0.05)(3)=7.815$。
  #key[记号方向：$alpha$ 越小，$chi^2_alpha(n)$ 越大；区间估计中分母上的两个分位数容易放反。]
]

#example("χ² 分布的线性变换/独立和")[
  #strong[题目]：设 $X_1,dots,X_5$ iid $N(0,1)$，$Y_1,dots,Y_3$ iid $N(0,1)$，两组独立。
  (1) 求 $sum_(i=1)^5 X_i^2 + sum_(j=1)^3 Y_j^2$ 的分布；
  (2) 求 $frac(sum_(i=1)^5 X_i^2 \/ 5, sum_(j=1)^3 Y_j^2 \/ 3)$ 的分布。

  #strong[解]：(1) 由构造，$sum X_i^2 ~ chi^2(5)$，$sum Y_j^2 ~ chi^2(3)$，且相互独立；由可加性
  $ sum X_i^2 + sum Y_j^2 ~ chi^2(8). $
  (2) 由 $F$ 分布构造，
  $ frac(sum X_i^2 \/ 5, sum Y_j^2 \/ 3) ~ F(5,3). $
]

=== t 分布

#defn("t 分布")[
  设 $n$ 为正整数。称随机变量 $T$ 服从自由度为 $n$ 的#strong[$t$ 分布]（Student 分布），记作 $T ~ t(n)$，若其密度为
  $ f_T(x) = frac(Gamma(frac(n+1,2)), sqrt(n pi) Gamma(frac(n,2))) (1 + frac(x^2,n))^(-(n+1)\/2), quad x in RR. $
  关于 $y$ 轴对称，钟形；$n$ 越大越接近标准正态。
]

#note("历史小故事")[
  $t$ 分布由威廉·戈塞（William Gosset）1908 年以笔名“Student”发表，当时他在都柏林的健力士酿酒厂工作；后来由费雪（R. A. Fisher）发扬光大。
  $t$ 检验及相关理论的名称即来自“Student”。
]

#thm("t 分布的构造与性质")[
  + #strong[构造]：设 $X ~ N(0,1)$，$Y ~ chi^2(n)$，且 $X$ 与 $Y$ 相互独立，则
    $ T = frac(X, sqrt(Y\/n)) ~ t(n). $
  + #strong[反之]：若 $T ~ t(n)$，$n>1$，则存在相互独立的 $X ~ N(0,1)$ 与 $Y ~ chi^2(n)$，使得 $T = frac(X, sqrt(Y\/n))$。
  + #strong[极限]：$T_n ->d N(0,1)$（$n->oo$）；当 $n$ 较大时 $t(n)$ 可用 $N(0,1)$ 近似。
  + #strong[矩]：$op("E")(T)=0$（$n>1$）；$op("Var")(T)=frac(n,n-2)$（$n>2$）。$n<=1$ 时期望不存在，$n<=2$ 时方差不存在。
  + 对称性：密度偶函数，$P(T>t)=P(T<-t)$。
]

#note("t 分布的上分位数")[
  对给定 $alpha in (0,1)$，若
  $ P(T > t_alpha(n)) = alpha, $
  则称 $t_alpha(n)$ 为 $t(n)$ 分布的#strong[$alpha$ 上分位数]。
  由对称性，
  $ t_(1-alpha)(n) = -t_alpha(n). $
  例如 $n=11$：$t_(0.025)(11)=2.201$，$t_(0.975)(11)=-2.201$；$n=28$：$t_(0.025)(28)=2.048$。
  #key[$t$ 分布表常只给右尾 $alpha<=0.5$；要用左尾时用对称性取负号。]
]

#example("由正态样本构造 t 统计量")[
  #strong[题目]：假设 $X_1,dots,X_n, Y_1,dots,Y_n$ 分别是来自正态总体 $N(0,n)$（即方差为 $n$）的两个独立样本。
  求
  $ Z = frac(sum_(i=1)^n X_i, sqrt(sum_(i=1)^n Y_i^2)) $
  的分布。

  #strong[解]：$X_i ~ N(0,n)$，故 $X_i\/sqrt(n) ~ N(0,1)$，
  $ xi_1 = frac(1,n) sum_(i=1)^n X_i = frac(1,sqrt(n)) sum_(i=1)^n frac(X_i,sqrt(n)) ~ N(0,1). $
  同理 $Y_i\/sqrt(n) ~ N(0,1)$，
  $ xi_2 = frac(1,n) sum_(i=1)^n Y_i^2 = sum_(i=1)^n (frac(Y_i,sqrt(n)))^2 ~ chi^2(n). $
  且 $xi_1$ 只依赖 $X_i$，$xi_2$ 只依赖 $Y_i$，两样本独立，故 $xi_1$ 与 $xi_2$ 独立。于是
  $ Z = frac(sum X_i, sqrt(sum Y_i^2)) = frac(frac(1,n) sum X_i, sqrt(frac(1,n) sum Y_i^2 \/ n)) = frac(xi_1, sqrt(xi_2\/n)) ~ t(n). $
  #key[关键：把 $N(0,n)$ 标准化成 $N(0,1)$，再硬凑出“标准正态 ÷ sqrt(χ²\/自由度)”。]
]

=== F 分布

#defn("F 分布")[
  设 $X ~ chi^2(m)$，$Y ~ chi^2(n)$，且 $X$ 与 $Y$ 相互独立，则称
  $ F = frac(X\/m, Y\/n) $
  服从自由度为 $(m,n)$ 的#strong[$F$ 分布]，记作 $F ~ F(m,n)$。其中 $m$ 为第一自由度（分子），$n$ 为第二自由度（分母）。
  其密度为
  $ f_F(x) = frac(Gamma(frac(m+n,2)), Gamma(frac(m,2)) Gamma(frac(n,2))) (frac(m,n))^(m\/2) x^(m\/2-1) (1 + frac(m,n)x)^(-(m+n)\/2), quad x>0; $
  课件不要求记密度，记住构造即可。
]

#thm("F 分布的构造与性质")[
  + #strong[构造]：$X~chi^2(m)$，$Y~chi^2(n)$ 独立 $=> F=frac(X\/m,Y\/n) ~ F(m,n)$。
  + #strong[反之]：若 $F~F(m,n)$，则存在独立 $X~chi^2(m)$、$Y~chi^2(n)$ 使 $F=frac(X\/m,Y\/n)$。
  + #strong[倒数]：若 $F ~ F(m,n)$，则 $frac(1,F) ~ F(n,m)$。
  + #strong[与 t 的关系]：若 $T ~ t(n)$，则 $T^2 ~ F(1,n)$。
  + #strong[数字特征]：
    $ op("E")F = frac(n, n-2) quad (n>2), quad op("Var")F = frac(2 n^2(m+n-2), m (n-2)^2 (n-4)) quad (n>4). $
  + 密度图形：右偏，$x>0$；$m,n$ 越大越集中。
]

#note("F 分布的上分位数与换算")[
  对给定 $alpha in (0,1)$，若
  $ P(F > f_alpha(m,n)) = alpha, $
  则称 $f_alpha(m,n)$ 为 $F(m,n)$ 的#strong[$alpha$ 上分位数]。
  #strong[重要换算]：
  $ f_(m,n)(1-alpha) = frac(1, f_(n,m)(alpha)). $
  等价地，$F_(1-alpha)(m,n) = 1\/F_alpha(n,m)$（注意#hl[自由度顺序互换]）。
  证明：若 $F~F(m,n)$，则 $1\/F ~ F(n,m)$，
  $ 1-alpha = P(F > f_(m,n)(1-alpha)) = P(frac(1,F) < frac(1,f_(m,n)(1-alpha))) = 1 - P(frac(1,F) >= frac(1,f_(m,n)(1-alpha))). $
  故 $P(frac(1,F) >= frac(1,f_(m,n)(1-alpha))) = alpha$，而 $frac(1,F) ~ F(n,m)$，所以 $frac(1,f_(m,n)(1-alpha)) = f_(n,m)(alpha)$。
  #key[查表只给右尾 $alpha<=0.5$ 时，左尾分位数用这个公式换算；自由度顺序千万别写反。]
]

#example("F 分布构造：平方和之比")[
  #strong[题目]：假设 $X_1,dots,X_15$ 是来自正态总体 $N(0,2^2)$ 的简单随机样本，求
  $ Z = frac(X_1^2+dots+X_10^2, 2(X_11^2+dots+X_15^2)) $
  的分布。

  #strong[解]：$X_i\/2 ~ N(0,1)$，故
  $ xi_1 = frac(X_1^2+dots+X_10^2,4) ~ chi^2(10), quad
    xi_2 = frac(X_11^2+dots+X_15^2,4) ~ chi^2(5). $
  两组变量独立，故 $xi_1,xi_2$ 独立。于是
  $ Z = frac(X_1^2+dots+X_10^2, 2(X_11^2+dots+X_15^2))
      = frac(xi_1 \/ 10, xi_2 \/ 5) ~ F(10,5). $
  #key[把 $X_i^2$ 除以 $sigma^2=4$，再分别除以自由度 $10$、$5$，最后做比值；常数 $2$ 正好来自 $4$ 与自由度之比。]
]

#method("识别三大分布：看“零件”")[
  + #strong[χ² 分布]：看到“标准正态的平方和”，或“正态总体方差 $S^2$ 的分布”（$frac((n-1)S^2,sigma^2)$）。
    识别信号：$sum Z_i^2$、$chi^2$ 可加。
  + #strong[t 分布]：看到“一个标准正态 ÷ sqrt(一个 χ² \/ 它的自由度)”，且分子分母独立。
    识别信号：$frac(X, S\/sqrt(n))$、$frac(overline(X)-mu, S\/sqrt(n))$。
  + #strong[F 分布]：看到“两个独立 χ² 各自除以自由度后的比”。
    识别信号：两个样本方差之比、$T^2$、方差比检验。

  #strong[做题四步]：
  + 先把每个正态变量标准化成 $N(0,1)$（除以 $sigma$）；
  + 平方得 $chi^2(1)$，相加得 $chi^2(n)$；
  + 若要 $t$，找一个 $N(0,1)$ 和一个独立的 $chi^2$ 做比值；
  + 若要 $F$，找两个独立的 $chi^2$ 做比值；注意 #key[分子分母的自由度顺序]。
]

#example("F 分布的倒数与 t²")[
  #strong[题目]：设 $T ~ t(10)$，$F ~ F(4,6)$。
  (1) 求 $T^2$ 的分布；(2) 求 $1\/F$ 的分布；(3) 用 $F$ 分位数表示 $P(T^2 <= c)$。

  #strong[解]：(1) 由构造 $T=frac(X,sqrt(Y\/10))$，$X~N(0,1)$，$Y~chi^2(10)$ 独立，则 $T^2=frac(X^2,Y\/10)=frac(X^2\/1,Y\/10) ~ F(1,10)$。
  (2) $1\/F ~ F(6,4)$。
  (3) $P(T^2<=c)=P(F(1,10)<=c)=1-P(F(1,10)>c)$；若 $P(T^2>c)=alpha$，则 $c=f_alpha(1,10)$。
]

== 正态总体的抽样定理

#thm("引理 1：正态分布的线性变换")[
  设 $bold(X) ~ N_n(bold(mu), bold(Sigma))$，$A$ 是 $k times n$ 的满秩矩阵，则
  $ A bold(X) ~ N_k(A bold(mu), A bold(Sigma) A^T). $
  特别地，$k=1$ 时，取 $A=(a_1,dots,a_n)$：
  $ A bold(X) = sum_(i=1)^n a_i X_i ~ N_1( sum_(i=1)^n a_i mu_i, sum_(i=1)^n a_i^2 sigma_i^2) quad ("当" X_i "独立时"). $
  若进一步 $X_i$ iid $N(mu,sigma^2)$，则任意线性组合仍正态，均值 $mu sum a_i$，方差 $sigma^2 sum a_i^2$。
]

#thm("引理 2：正交变换保持独立标准正态")[
  设 $bold(X) ~ N_n(0, sigma^2 I_n)$，$I_n$ 为 $n$ 阶单位阵，$A$ 为 $n times n$ 正交矩阵（$A A^T = I_n$）。
  令 $bold(Y) = A bold(X)$，则
  $ bold(Y) ~ N_n(0, sigma^2 I_n). $
  即正交变换后的各分量仍相互独立、同方差 $sigma^2$、均值 0（当 $sigma=1$ 时是 iid $N(0,1)$）。
]

#thm("正态总体抽样基本定理（一个总体）")[
  设总体 $X ~ N(mu,sigma^2)$，$X_1,dots,X_n$ 是来自 $X$ 的样本，样本均值 $overline(X)=frac(1,n)sum X_i$，样本方差 $S^2=frac(1,n-1)sum (X_i-overline(X))^2$，则
  + $overline(X) ~ N(mu, frac(sigma^2,n))$，即 $frac(overline(X)-mu, sigma\/sqrt(n)) ~ N(0,1)$；
  + $frac((n-1)S^2, sigma^2) ~ chi^2(n-1)$；
  + #hl[$overline(X)$ 与 $S^2$ 相互独立]。
]

#note("证明思路：正交变换")[
  先考虑 $mu=0,sigma=1$ 的情形。构造正交矩阵 $A$，第一行为 $(1\/sqrt(n),dots,1\/sqrt(n))$，其余行任取与前一行正交且彼此正交的单位向量。令
  $ bold(Y) = (Y_1,dots,Y_n)^T = A (X_1,dots,X_n)^T. $
  由引理 2，$Y_1,dots,Y_n$ 独立同分布 $N(0,1)$。而
  $ Y_1 = frac(1,sqrt(n)) sum_(i=1)^n X_i = sqrt(n) overline(X), $
  $ sum_(i=1)^n Y_i^2 = sum_(i=1)^n X_i^2 = sum_(i=1)^n (X_i-overline(X))^2 + n overline(X)^2. $
  因此
  $ (n-1)S^2 = sum_(i=2)^n Y_i^2 ~ chi^2(n-1). $
  又 $overline(X)=Y_1\/sqrt(n)$ 只依赖 $Y_1$，$(n-1)S^2$ 只依赖 $Y_2,dots,Y_n$，而 $Y_i$ 独立，故 $overline(X)$ 与 $S^2$ 独立。
  一般 $mu,sigma$ 情形：令 $X_i^* = frac(X_i-mu,sigma) ~ N(0,1)$，用标准化后的样本套用上述结论，再换回即可。
  #key[独立性不是“显然”，是正交变换把“均值方向”和“偏差平方和方向”分到正交坐标轴上得到的。]
]

#thm("两个正态总体的抽样定理")[
  设总体 $X ~ N(mu_1,sigma_1^2)$，$Y ~ N(mu_2,sigma_2^2)$ 相互独立；$X_1,dots,X_(n_1)$ 为 $X$ 的样本，$Y_1,dots,Y_(n_2)$ 为 $Y$ 的样本，两个样本独立。记
  $ overline(X) = frac(1,n_1) sum_(i=1)^(n_1) X_i, quad S_1^2 = frac(1,n_1-1) sum_(i=1)^(n_1) (X_i-overline(X))^2, $
  $ overline(Y) = frac(1,n_2) sum_(j=1)^(n_2) Y_j, quad S_2^2 = frac(1,n_2-1) sum_(j=1)^(n_2) (Y_j-overline(Y))^2. $
  则
  + $frac(S_1^2 \/ sigma_1^2, S_2^2 \/ sigma_2^2) ~ F(n_1-1, n_2-1). $
    特别地，当 $sigma_1^2 = sigma_2^2$ 时，$frac(S_1^2,S_2^2) ~ F(n_1-1,n_2-1)$。
  + 当 $sigma_1^2 = sigma_2^2 = sigma^2$ 时，令合并方差
    $ S_w^2 = frac((n_1-1)S_1^2+(n_2-1)S_2^2, n_1+n_2-2), $
    则
    $ T = frac(overline(X)-overline(Y)-(mu_1-mu_2), S_w sqrt(frac(1,n_1)+frac(1,n_2))) ~ t(n_1+n_2-2). $
]

#note("两个抽样定理的记忆")[
  + 方差比：$frac(S_1^2\/sigma_1^2, S_2^2\/sigma_2^2) = frac(frac((n_1-1)S_1^2,sigma_1^2)\/(n_1-1), frac((n_2-1)S_2^2,sigma_2^2)\/(n_2-1))$；
    分子分母各是 $chi^2$ 除以自由度，且独立，所以是 $F$。
  + 均值差：若方差相等，$overline(X)-overline(Y) ~ N(mu_1-mu_2, sigma^2(1\/n_1+1\/n_2))$；
    $S_w^2$ 是 $sigma^2$ 的无偏估计，且 $(n_1+n_2-2)S_w^2\/sigma^2 ~ chi^2(n_1+n_2-2)$，分子分母独立，所以是 $t(n_1+n_2-2)$。
  #key[两样本 $t$ 使用了“方差相等”假设；若方差不相等，不能直接套 $S_w$（近似用 Welch $t$，非本课程重点）。]
]

#example("正态总体均值与方差的概率计算")[
  #strong[题目]：设 $X_1,dots,X_16$ iid $N(mu,sigma^2)$，$S^2$ 为样本方差。求 $P(frac(15 S^2, sigma^2) <= 24.996)$。

  #strong[解]：由抽样定理，$frac(15S^2,sigma^2) ~ chi^2(15)$。查表（自由度 15）：
  $ P(frac(15S^2,sigma^2) <= 24.996) = 1 - P(chi^2(15) > 24.996). $
  查 $chi^2_(0.05)(15) approx 24.996$，故概率为 $0.95$。
]

#example("利用 t 分布求概率")[
  #strong[题目]：设 $X_1,dots,X_10$ iid $N(mu,sigma^2)$，$overline(X)$ 与 $S^2$ 分别为样本均值与样本方差。求 $P(frac(overline(X)-mu, S\/sqrt(10)) <= 1.833)$。

  #strong[解]：由抽样定理推论，
  $ T = frac(overline(X)-mu, S\/sqrt(n)) = frac(frac(overline(X)-mu,sigma\/sqrt(n)), sqrt(frac((n-1)S^2,sigma^2)\/(n-1))) ~ t(n-1). $
  这里 $n=10$，故 $T ~ t(9)$。查表 $t_(0.05)(9)=1.833$，所以
  $ P(T<=1.833) = 1-P(T>1.833) = 1-0.05 = 0.95. $
  #key[注意 $t$ 分布构造中的分母是 $S\/sqrt(n)$，不是 $sigma\/sqrt(n)$；$sigma$ 未知时才用 $t$。]
]

#extend("从抽样定理到统计推断")[
  + #strong[区间估计]：第六章用 $overline(X) ~ N(mu,sigma^2\/n)$、$frac((n-1)S^2,sigma^2) ~ chi^2(n-1)$、两样本 $t$ 与 $F$ 构造枢轴量。
  + #strong[假设检验]：$t$ 检验、$chi^2$ 检验、$F$ 检验分别对应均值、方差、方差比的检验。
  + #strong[回归与方差分析]：平方和分解 $sum(X_i-overline(X))^2$ 与自由度分解是 ANOVA 的核心；正态线性模型的 $F$ 统计量也来自两个独立 $chi^2$ 之比。
  + #strong[大样本]：总体非正态时，$overline(X)$ 由 CLT 近似正态；方差用 $S^2$ 替代，得到 $z$ 近似区间（见第六章）。
]

== 本章总结与题型对照

#table(
  columns: (1.25fr, 1.45fr, 1.9fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题型], [识别信号], [固定动作]),
  [统计量判断], [含不含未知参数], [只由样本与已知常数构成；$overline(X),S^2,A_k,B_k$],
  [经验分布函数], [$F_n(x)$、样本比例], [写成 $1\/n sum 1_({X_i<=x})$；$n F_n(x)~B(n,F(x))$],
  [正态平方和], [“$sum X_i^2$”或“$chi^2$”], [标准化：$sum (X_i-mu)^2\/sigma^2 ~ chi^2(n)$],
  [t 统计量], [“$overline(X)-mu$ 除以 $S$”], [$frac(overline(X)-mu,S\/sqrt(n))~t(n-1)$],
  [F 统计量], [“两个方差比”或“平方和之比”], [各除自由度，确保独立；$frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2)$],
  [分位数换算], [$F$ 左尾 / $t$ 左尾], [$t_(1-alpha)=-t_alpha$；$f_(m,n)(1-alpha)=1\/f_(n,m)(alpha)$],
  [样本均值 / 方差分布], [“正态总体”], [抽样定理三件套；注意 $S^2$ 分母 $n-1$],
  [两总体], [两个样本、两个方差], [先判方差已知 / 未知但相等；$F$ 与合并 $t$],
)

#exam("考前必背")[
  + #hl[经验分布]：$F_n(x)=frac(1,n)\#{i:X_i<=x}$，非降右连续；$F_n(x)->p F(x)$，Glivenko–Cantelli 一致收敛。
  + #hl[样本均值方差]：$overline(X)=frac(1,n)sum X_i$，$S^2=frac(1,n-1)sum(X_i-overline(X))^2$；$B_2=frac(n-1,n)S^2$。
  + #hl[χ²]：$sum_(i=1)^n Z_i^2 ~ chi^2(n)$；$op("E")=n$，$op("Var")=2n$；可加性；$chi^2_alpha(n)$ 是右尾分位数。
  + #hl[t]：$frac(Z,sqrt(Y\/n)) ~ t(n)$；$op("E")=0$（$n>1$），$op("Var")=n\/(n-2)$（$n>2$）；$t_(1-alpha)=-t_alpha$。
  + #hl[F]：$frac(X\/m,Y\/n) ~ F(m,n)$；$1\/F ~ F(n,m)$；$T^2 ~ F(1,n)$；$f_(m,n)(1-alpha)=1\/f_(n,m)(alpha)$。
  + #hl[正态抽样定理]：$overline(X) ~ N(mu,sigma^2\/n)$；$frac((n-1)S^2,sigma^2) ~ chi^2(n-1)$；$overline(X)$ 与 $S^2$ 独立；$frac(overline(X)-mu,S\/sqrt(n)) ~ t(n-1)$。
  + #hl[两样本]：$frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2) ~ F(n_1-1,n_2-1)$；等方差时合并 $t(n_1+n_2-2)$。
]

#selfcheck[
  + 什么是统计量？$overline(X)$、$S^2$、$overline(X)-mu$（$mu$ 未知）中哪些是统计量？
  + 设 $X_1,dots,X_n$ iid $N(0,1)$，求 $sum X_i^2$ 的分布、期望与方差。
  + 正态总体下 $frac(overline(X)-mu,S\/sqrt(n))$ 服从什么分布？前提是什么？
  + 两正态总体方差比的枢轴量是什么？服从什么分布？
  + 为什么样本方差 $S^2$ 的分母取 $n-1$ 而不是 $n$？
]
