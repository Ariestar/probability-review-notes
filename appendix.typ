#import "template.typ": *

= 附录

== 常见分布总表

记 $q=1-p$。下表把“分布律 / 密度、期望、方差”放在一起，便于闭卷默写。

=== 离散型分布

#block(inset: 0em, breakable: false)[
  #set text(size: 8.5pt)
  #table(
    columns: (1.05fr, 0.8fr, 3.1fr, 2.0fr),
    align: (left, center, left, center),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([分布], [记号], [分布律 $P(X=k)$], [期望 / 方差]),
    [0–1], [$B(1,p)$], [$p^k q^(1-k)$，$k=0,1$], [$p$ ; $p q$],
    [二项], [$B(n,p)$], [$C_n^k p^k q^(n-k)$，$k=0,dots,n$], [$n p$ ; $n p q$],
    [泊松], [$P(lambda)$], [$lambda^k "e"^(-lambda) / k!$，$k=0,1,dots$], [$lambda$ ; $lambda$],
    [几何], [$G(p)$], [$q^(k-1) p$，$k>=1$], [$1/p$ ; $q/p^2$],
    [负二项], [$"NB"(r,p)$], [$C_(k-1)^(r-1) p^r q^(k-r)$，$k>=r$], [$r/p$ ; $r q/p^2$],
    [超几何], [$H(N,M,n)$], [$C_M^k C_(N-M)^(n-k) / C_N^n$], [$n p$ ; $n p q (N-n)/(N-1)$],
  )
]
#text(size: 9pt)[
  超几何中 $p=M/N$，$q=1-p$。典型场景：0–1（一次成败）、二项（$n$ 次独立试验成功数）、泊松（固定时间 / 空间稀有事件数）、
  几何（首次成功等待）、负二项（第 $r$ 次成功等待）、超几何（不放回抽样的次品数）。
]

=== 连续型分布

#block(inset: 0em, breakable: false)[
  #set text(size: 8.5pt)
  #table(
    columns: (1.0fr, 0.9fr, 3.2fr, 2.0fr),
    align: (left, center, left, center),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([分布], [记号], [密度 $f(x)$], [期望 / 方差]),
    [均匀], [$U(a,b)$], [$1/(b-a)$，$a<x<b$], [$(a+b)/2$ ; $(b-a)^2/12$],
    [指数], [$"Exp"(lambda)$], [$lambda "e"^(-lambda x)$，$x>0$], [$1/lambda$ ; $1/lambda^2$],
    [Gamma], [$Gamma(alpha,beta)$], [$beta^alpha x^(alpha-1) "e"^(-beta x) / Gamma(alpha)$], [$alpha/beta$ ; $alpha/beta^2$],
    [正态], [$N(mu,sigma^2)$], [$frac(1,sqrt(2pi)sigma) "e"^(-(x-mu)^2/(2sigma^2))$], [$mu$ ; $sigma^2$],
    [卡方], [$chi^2(k)$], [$Gamma(k/2,1/2)$ 的密度], [$k$ ; $2k$],
    [Weibull], [$W(a,b)$], [$a b y^(b-1) "e"^(-a y^b)$，$y>0$], [— ; —],
    [对数正态], [$"LN"(mu,sigma^2)$], [$frac(1,sqrt(2pi)sigma y) "e"^(-(ln y-mu)^2/(2sigma^2))$，$y>0$], [— ; —],
    [Rayleigh], [$R(sigma)$], [$frac(r,sigma^2) "e"^(-r^2/(2sigma^2))$，$r>0$], [— ; —],
  )
]
#text(size: 9pt)[
  典型场景：均匀（区间等可能）、指数（无记忆等待 / 寿命）、Gamma（多个指数等待之和）、正态（测量误差、独立因素叠加）、
  卡方（正态平方和）、Weibull（寿命 / 可靠性）、对数正态（股价 / 收入等右偏正值）、Rayleigh（二维正态的模长）。
]

== 考前 30 分钟速记

=== 三章易混概念对照

#table(
  columns: (1.1fr, 1.5fr, 1.6fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([易混对], [区别], [一句话判据]),
  [互斥 vs 独立], [互斥：不能同时发生；独立：一个发生不改变另一个的概率], [正概率下，互斥必不独立],
  [频率 vs 概率], [频率是试验结果，概率是模型参数], [频率稳定到概率（大数定律）],
  [分布函数 vs 密度], [$F$ 是概率，$f$ 是概率密度], [$P(a<X<=b)=integral_a^b f=F(b)-F(a)$],
  [边缘 vs 条件], [边缘是“只看一个”，条件是“已知另一个”], [$f_X$ 与 $f_(X|Y)$ 分母不同],
  [不相关 vs 独立], [不相关只无线性关系；独立无任何关系], [二元正态下二者等价],
  [事件概率 vs 概率密度], [$P(A) in [0,1]$；$f(x)$ 可大于 1], [$f$ 必须积分后才得概率],
)

=== 必背公式卡

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + $P(B mid A)=frac(P(A B),P(A))$；$P(A B)=P(A)P(B mid A)$。
  + $P(B)=sum_i P(A_i)P(B mid A_i)$；$P(A_i mid B)=frac(P(A_i)P(B mid A_i),sum_j P(A_j)P(B mid A_j))$。
  + $B(n,p)$：$C_n^k p^k q^(n-k)$；$P(lambda)$：$lambda^k "e"^(-lambda)\/k!$；$H(N,M,n)$：$C_M^k C_(N-M)^(n-k)\/C_N^n$。
  + $G(p)$：$q^(k-1)p$；$U(a,b)$：$1\/(b-a)$；$"Exp"(lambda)$：$lambda "e"^(-lambda x)$。
  + $N(mu,sigma^2)$ 标准化：$Z=(X-mu)\/sigma$，$P(a<=X<=b)=Phi((b-mu)\/sigma)-Phi((a-mu)\/sigma)$。
  + 卷积：$f_(X+Y)(z)=integral f_X(x)f_Y(z-x) dif x$（独立）。
  + 极值：$F_max=[F]^n$，$F_min=1-[1-F]^n$。
  + 变换：$f_Y(y)=f_X(g^(-1)(y)) abs(dif g^(-1)(y)\/dif y)$。
  + $op("E")(g(X))=sum g(x_k)p_k$ 或 $integral g(x)f(x) dif x$。
  + $op("Var")(X)=op("E")(X^2)-(op("E")X)^2$；$op("Var")(a X+b)=a^2op("Var")(X)$。
  + $op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y$；$rho=op("Cov")\/(sigma_X sigma_Y)$，$|rho|<=1$。
  + 二元正态条件：$X mid Y=y ~ N(mu_1+rho frac(sigma_1,sigma_2)(y-mu_2), sigma_1^2(1-rho^2))$。
]

=== 看到题，先问三句话

#table(
  columns: (auto, 2.2fr, 2.4fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([问题], [若答“是”], [若答“否”]),
  [样本点有限且等可能？], [古典概型，数样本点], [几何（连续均匀）或条件 / 全概率],
  [一个变量还是多个变量？], [多维：先写联合分布], [一维：F / p / f 三选一],
  [要求“和 / 商 / 极值 / 函数”？], [卷积 / 商公式 / 极值公式 / 变换法], [先求分布再算数字特征],
  [知道结果反推原因？], [贝叶斯], [全概率或条件概率],
  [两个变量是否独立？], [联合 = 边缘乘积；卷积可用], [必须用联合密度 / 条件分布],
)

== 公式速查

=== 概率与计数

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 古典概型：$P(A)=|A|/|Omega|$。
  + 几何概型：$P(A)=m(A)/m(Omega)$（长度 / 面积 / 体积）。
  + 加法公式：$P(A union B)=P(A)+P(B)-P(A B)$。
  + 容斥：$P(union.big_(i=1)^n A_i)=sum P(A_i)-sum P(A_i A_j)+dots+(-1)^(n-1)P(A_1dots A_n)$。
  + 次可加：$P(union.big_i A_i)<=sum_i P(A_i)$；Bonferroni：$P(inter.big_i A_i)>=sum_i P(A_i)-(n-1)$。
  + 条件概率：$P(B mid A)=P(A B)/P(A)$。
  + 乘法公式：$P(A B)=P(A)P(B mid A)$；$P(A B C)=P(A)P(B mid A)P(C mid A B)$。
  + 全概率：$P(B)=sum_i P(A_i)P(B mid A_i)$。
  + 贝叶斯：$P(A_i mid B)=frac(P(A_i)P(B mid A_i),sum_j P(A_j)P(B mid A_j))$。
  + 独立：$P(A B)=P(A)P(B)$；多事件需所有子集乘积。
  + 至少一个：$P(union.big_(i=1)^n A_i)=1-product_(i=1)^n(1-P(A_i))$（独立时）。
  + 排列组合：$A_n^m=n!/(n-m)!$，$C_n^m=n!/(m!(n-m)!)$，可重复排列 $n^m$，多组组合 $n!/(n_1!dots n_k!)$。
]

=== 随机变量与分布

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + $F(x)=P(X<=x)$；$P(a<X<=b)=F(b)-F(a)$；$P(X=x)=F(x)-F(x-0)$。
  + 离散：$p_k=P(X=x_k)$，$sum p_k=1$，$F(x)=sum_(x_k<=x)p_k$。
  + 连续：$F(x)=integral_(-oo)^x f(t)dif t$，$integral f=1$，$P(a<X<=b)=integral_a^b f$，$P(X=x)=0$。
  + 正态标准化：$Z=(X-mu)/sigma ~ N(0,1)$；$P(a<=X<=b)=Phi((b-mu)/sigma)-Phi((a-mu)/sigma)$；$Phi(-x)=1-Phi(x)$。
  + 指数无记忆：$P(X>s+t mid X>s)=P(X>t)$。
  + 离散函数分布：$P(Y=y_j)=sum_(g(x_i)=y_j)P(X=x_i)$。
  + 连续函数分布：$f_Y(y)=f_X(g^(-1)(y))|dif g^(-1)(y)/dif y|$（单调）；多根时求和。
  + 和的卷积：$f_(X+Y)(z)=integral f_X(x)f_Y(z-x)dif x$（独立）。
  + 商的密度：$f_(X/Y)(z)=integral |y|f(y z,y)dif y$。
  + 最大值 / 最小值：$F_max=[F]^n$，$F_min=1-[1-F]^n$。
]

=== 期望、方差与协方差

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + $op("E")(g(X))=sum_k g(x_k)p_k$（离散）；$=integral g(x)f(x)dif x$（连续）。
  + $op("E")(a X+b)=a op("E")X+b$；$op("E")(X+Y)=op("E")X+op("E")Y$（无条件）。
  + $X,Y$ 独立 $=>$ $op("E")(X Y)=op("E")X op("E")Y$。
  + $op("Var")(X)=op("E")(X^2)-(op("E")X)^2$；$op("Var")(a X+b)=a^2op("Var")(X)$。
  + $op("Var")(X+-Y)=op("Var")X+op("Var")Y+-2op("Cov")(X,Y)$。
  + $op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y$；$op("Cov")(a X+b Y,Z)=a op("Cov")(X,Z)+b op("Cov")(Y,Z)$。
  + $rho=op("Cov")(X,Y)/(sigma_X sigma_Y)$；$|rho|<=1$；$|rho|=1 <==>$ 几乎必然线性关系。
  + 独立 $=>$ 不相关；不相关 $arrow.r.double.long$ 独立（二元正态除外：$rho=0 <==>$ 独立）。
  + Chebyshev：$P(|X-op("E")X|>=epsilon)<=op("Var")(X)/epsilon^2$。
  + Markov：$P(X>=c)<=op("E")X/c$（$X>=0$）。
  + 全期望：$op("E")X=op("E")[op("E")(X mid Y)]$。
]

== 高频易错点清单

#block(fill: rgb("#FBF0EE"), stroke: 0.5pt + rgb("#E3B5AE"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + #strong[互斥 ≠ 独立]：正概率下，互斥必不独立；独立必不互斥。
  + #strong[条件概率方向]：$P(A mid B)$ 与 $P(B mid A)$ 不同；贝叶斯公式的分母是全概率。
  + #strong[全概率划分]：各 $A_i$ 必须两两不交且并为 $Omega$；漏掉一种情形是最常见的错。
  + #strong[古典概型计数]：先判断“有序 / 无序、有放回 / 无放回”，否则样本点不等可能。
  + #strong[几何概型]：“随机取”的机制必须明确；Bertrand 奇论说明不同机制给不同答案。
  + #strong[分布函数]：右连续，不是左连续；$P(X=x)$ 是跳跃高度。
  + #strong[密度]：$f(x)$ 不是概率，$f(x)>1$ 完全可能；$P(X=x)=0$ 不等于不可能。
  + #strong[连续型区间端点]：$P(a<=X<=b)=P(a<X<b)$，端点无差别。
  + #strong[函数分布]：非单调时方程有多个根，必须把各根的概率相加；别忘了雅可比绝对值。
  + #strong[期望存在性]：绝对收敛才存在；柯西分布、$k<=1$ 的 Pareto 分布期望不存在。
  + #strong[方差公式]：$op("Var")(X)=E(X^2)-(E X)^2$，不要忘记减号；$op("Var")(a X+b)=a^2op("Var")(X)$。
  + #strong[独立与乘积期望]：独立是充分条件，不是必要条件；不独立也可能 $E(X Y)=E X E Y$。
  + #strong[协方差]：$op("Cov")(X,Y)=0$ 只说明不相关；除二元正态外，不能推出独立。
  + #strong[联合 vs 边缘]：边缘分布不能反推联合；必须知道相依结构（ Copula 或条件分布）。
  + #strong[边缘密度积分限]：先画支撑区域，再定上下限；三角形、圆盘最容易错。
  + #strong[独立性判别]：连续型要看 $f=f_X f_Y$ 在整个平面几乎处处成立，且支撑区域为直积。
  + #strong[卷积]：独立才能写成 $f_X * f_Y$；不独立要用联合密度 $f(x,z-x)$。
  + #strong[极值]：最大值分布是 $F^n$，最小值是 $1-(1-F)^n$，不要弄反。
  + #strong[变换雅可比]：$J=partial(x)/partial(y)$（旧变量对新变量），取绝对值；线性变换别把矩阵方向写反。
  + #strong[多元正态]：参数是 $mu$ 与 $Sigma$；$rho=0$ 等价独立只对正态成立。
  + #strong[条件密度]：$f_(X|Y)=f/f_Y$，分母是边缘密度不是联合密度。
  + #strong[条件期望]：$op("E")(X mid Y)$ 是随机变量，$op("E")(X mid Y=y)$ 是数；两者不要混。
  + #strong[分位数]：$F(q_alpha)=alpha$；离散型要用广义逆，不能直接解方程。
]

== 复习路线建议

#block(fill: rgb("#F0F7F2"), stroke: 0.5pt + rgb("#B7D3C0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + #strong[第一轮（3 天）]：按本笔记目录通读，重点掌握定义、定理条件与常见分布表；每节做完例题后遮住解答重做。
  + #strong[第二轮（3 天）]：只做“题型识别”——看到题先判断属于古典 / 几何 / 条件 / 全概率 / 独立性 / 卷积 / 变换 / 协方差，再动手。
  + #strong[第三轮（2 天）]：刷课件例题与作业题，整理错题；特别关注“边缘 vs 联合”“不相关 vs 独立”“雅可比方向”三类高频错误。
  + #strong[考前]：背常见分布表与公式速查；闭卷复现：全概率公式、贝叶斯公式、卷积公式、二元正态条件分布、协方差双线性。
]

#align(center)[
  #v(1em)
  #text(size: 9pt, fill: rgb("#7A8699"))[— 笔记完 —]
]
