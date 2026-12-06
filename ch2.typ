#import "template.typ": *

= 第二章 随机变量及其分布

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：把“事件”升级为“变量”——用随机变量 $X(omega)$ 把样本点映射为实数，
    再用分布函数 $F(x)=P(X<=x)$、分布律（离散）或密度函数（连续）完整刻画其取值规律。
    本章要熟练掌握：五大离散分布、四大连续分布、随机变量函数的分布、期望与方差的计算与性质。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.5fr, 0.6fr, 2.3fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [分布函数与性质], [★★★], [求 $F(x)$、用 $F$ 算概率、判断类型],
    [离散型与常见分布], [★★★], [分布律、二项 / 泊松 / 超几何 / 几何],
    [连续型与常见分布], [★★★], [密度、均匀 / 指数 / 正态、查表],
    [随机变量函数的分布], [★★★], [离散列表、连续 CDF / 微分法、非单调多根],
    [数学期望], [★★★], [定义、LOTUS、线性性、常见分布期望],
    [方差], [★★★], [定义 / 公式、性质、Chebyshev],
    [矩 / 分位数 / 偏度峰度], [★★], [概念、计算],
  )
]

#insight("本章一句话")[
  分布函数 $F$ 是随机变量的#hl[完整身份证]；离散看“列表”，连续看“密度”，
  求函数的分布就是#hl[把 $Y$ 的事件翻译回 $X$ 的事件]；期望 / 方差只是分布的两种“摘要”。
]

== 随机变量与分布函数

#defn("随机变量")[
  设 $S$ 是随机试验，其概率空间为 $(Omega,cal(F),P)$。若对每个样本点 $omega in Omega$，
  都有唯一的实数 $X(omega)$ 与之对应，且对任意实数 $x$，${omega: X(omega)<=x} in cal(F)$，
  则称 $X(omega)$ 为#strong[随机变量]，简记 $X$。
]

#note("为什么引入随机变量")[
  样本空间可能是文字、图形甚至抽象集合，不便运算。随机变量把样本点“数字化”，
  从而可以用微积分、求和等工具研究随机现象。例如掷两枚骰子，样本空间有 36 个点；
  若关心“收益”，直接定义 $X(omega)$ 为收益金额，就把 36 个结果压缩成 3 个数值。
]

#example("两枚骰子的收益")[
  掷两枚骰子，规定：点数和为 12 中奖 1 万元，和为 11 中奖 5000 元，和为 10 中奖 1000 元，其余不中奖。
  用 $X$ 表示参与者收益，则 $X$ 是随机变量：
  $ X(omega) = cases(10000 & quad omega=(6,6), 5000 & quad omega in {(5,6),(6,5)}, 1000 & quad omega in {(4,6),(5,5),(6,4)}, 0 & quad "其他") $
  更清楚地，$P(X=10000)=1/36$，$P(X=5000)=2/36$，$P(X=1000)=3/36$，$P(X=0)=30/36$。
]

#defn("分布函数")[
  设 $X$ 是随机变量，对任意实数 $x$，称
  $ F(x) = P(X <= x), quad -oo < x < +oo $
  为 $X$ 的#strong[分布函数]（CDF）。
]

#thm("分布函数的四条性质")[
  + #strong[规范性]：$0 <= F(x) <= 1$；
  + #strong[单调不减]：若 $a<b$，则 $F(a) <= F(b)$；
  + #strong[极限]：$F(-oo)=lim_(x->-oo)F(x)=0$，$F(+oo)=lim_(x->+oo)F(x)=1$；
  + #strong[右连续]：$F(x+0)=F(x)$。
  反之，任一满足上述四条的函数必是某个随机变量的分布函数。
]

#thm("用分布函数计算概率")[
  $ P(x_1 < X <= x_2) = F(x_2) - F(x_1); $
  $ P(X = x) = F(x) - F(x-0), $
  即 $F$ 在 $x$ 处的跳跃高度等于 $P(X=x)$。
]

#example("靶盘上的距离")[
  一个靶子是半径为 2 m 的圆盘，设击中靶上任一同心圆盘上的点的概率与该圆盘面积成正比，
  且每一枪都能击中靶子。$X$ 表示弹着点与圆心的距离，求 $X$ 的分布函数。

  #strong[解] 当 $x<0$ 时，$F(x)=0$；当 $x>=2$ 时，$F(x)=1$；当 $0<=x<2$ 时，由面积比
  $ F(x)=P(X<=x)=frac(pi x^2, pi dot 2^2)=frac(x^2,4). $
  故
  $ F(x) = cases(0 & quad x<0, x^2/4 & quad 0<=x<2, 1 & quad x>=2). $
  注意 $F$ 在 $[0,2]$ 上连续，故 $X$ 是连续型随机变量。
]

#note("分布函数与随机变量")[
  + 不同的随机变量可以有相同的分布函数（例如掷一枚均匀硬币与掷一枚均匀骰子，只记录“是否出现 6”，可构造不同样本空间但同一分布）。
  + 分布函数相同，不意味着随机变量相同；分布只刻画“取值的概率规律”，不刻画样本空间上的具体构造。
  + #hl[分布函数完整决定随机变量的所有概率性质]。
]

== 离散型随机变量

#defn("离散型随机变量与分布律")[
  若随机变量 $X$ 的全部可能取值为有限个或可列无穷个 ${x_1,x_2,dots}$，则称 $X$ 为#strong[离散型随机变量]。
  称
  $ p_k = P(X=x_k), quad k=1,2,dots $
  为 $X$ 的#strong[分布律]（概率函数），常用表格表示：
  #align(center)[
    #table(
      columns: (auto, auto, auto, auto, auto),
      align: center,
      stroke: 0.5pt + rgb("#C9D3E0"),
      table.header([$X$], [$x_1$], [$x_2$], [$dots$], [$x_k$]),
      [$P$], [$p_1$], [$p_2$], [$dots$], [$p_k$],
    )
  ]
  分布律满足：$p_k>=0$，且 $sum_(k>=1) p_k = 1$。
]

#thm("分布律与分布函数互相决定")[
  $ F(x) = sum_(x_k <= x) p_k, quad p_k = F(x_k) - F(x_k-0). $
  $F$ 是阶梯函数，在 $x_k$ 处跳跃 $p_k$；反之，已知阶梯跳跃可还原分布律。
]

#method("离散分布识别：看“计数”还是“等待”")[
  + #strong[固定 $n$ 次试验，数成功次数] $->$ 二项 $B(n,p)$；
  + #strong[固定时间 / 空间，数稀有事件] $->$ 泊松 $P(lambda)$；
  + #strong[不放回抽样，数某类个数] $->$ 超几何 $H(N,M,n)$；
  + #strong[等首次成功] $->$ 几何 $G(p)$；#strong[等第 $r$ 次成功] $->$ 负二项 / 帕斯卡；
  + #strong[一次试验只有成败] $->$ 0–1 分布。
  #strong[判断口诀]：有“次数上限”想二项，有“稀有 / 泊松流”想泊松，有“不放回”想超几何，有“首次 / 第 r 次”想几何 / 负二项。
]

#defn("0–1 分布（伯努利分布）")[
  若 $X$ 只取 0、1 两个值，且
  $ P(X=1)=p, quad P(X=0)=1-p=q, quad 0<p<1, $
  则称 $X$ 服从参数为 $p$ 的#strong[0–1 分布]，记 $X ~ B(1,p)$。
  其背景是#strong[伯努利试验]：一次试验只有两个结果 $A$ 与 $overline(A)$。
]

#defn("二项分布")[
  在 #hl[$n$ 重伯努利试验]中，$X$ 表示事件 $A$ 出现的次数，则
  $ P(X=k) = C_n^k p^k (1-p)^(n-k), quad k=0,1,dots,n. $
  称 $X$ 服从参数为 $n,p$ 的#strong[二项分布]，记 $X ~ B(n,p)$。
]

#thm("二项分布的推导")[
  令 $X_j$ 为第 $j$ 次试验中 $A$ 是否出现（出现取 1，否则取 0），则 $X=X_1+dots+X_n$。
  “$X=k$”等价于“$n$ 次中有某 $k$ 次出现 $A$，其余 $n-k$ 次不出现”。指定哪 $k$ 次出现有 $C_n^k$ 种方式；
  每一种指定方式对应的事件概率为 $p^k(1-p)^(n-k)$（由独立性）。这些事件两两互斥，故
  $ P(X=k)=C_n^k p^k(1-p)^(n-k). $
]

#thm("二项分布的众数")[
  若 $X ~ B(n,p)$，则使 $P(X=k)$ 最大的 $k$ 为
  $ k = floor((n+1)p). $
  若 $(n+1)p$ 为整数，则 $k=(n+1)p$ 与 $k=(n+1)p-1$ 同时为众数。
  证明：考察比值 $P(X=k)/P(X=k-1)$，令其 $>=1$ 即可。
]

#example("灯泡的一级品率")[
  某类灯泡使用时数在 1500 小时以上为一级品，已知一批产品的一级品率为 0.2。现抽取 20 只检查，
  求其中恰有 $k$ 只一级品的概率。

  #strong[解] 设 $X$ 为 20 只中一级品的只数，则 $X ~ B(20,0.2)$，
  $ P(X=k)=C_20^k (0.2)^k (0.8)^(20-k), quad k=0,1,dots,20. $
  例如 $P(X=4)=C_20^4(0.2)^4(0.8)^16 approx 0.218$。
]

#example("2017 年美联航超售事件")[
  航空公司希望“所有到达机场的乘客均能登机”的概率不小于 95%。历史数据显示，购票后不能到达机场的乘客比例为 2%。
  对于波音 747-400（408 个座位），最多可以超售几张票？

  #strong[解] 设超售 $m$ 张，则售票 $n=408+m$ 张，到达人数 $X ~ B(n,0.98)$。
  要求 $P(X<=408)>=0.95$。用二项分布计算（或正态近似），找满足条件的最大 $m$。
  这类“超售”问题的本质是：用二项分布的分位数控制“溢出”概率。
]

#example("设备维修与备份")[
  有 80 台设备，每台发生故障的概率为 0.01，各台是否故障相互独立。
  (1) 若分给 4 名维修工，每人负责 20 台，求每名维修工“至少 2 台同时故障”的概率；
  (2) 若 80 台共用 3 名维修工，求“至少 4 台同时故障”的概率。

  #strong[解] (1) 每人负责的 20 台中故障台数 $X_i ~ B(20,0.01)$，
  $ P(X_i>=2)=1-P(X_i=0)-P(X_i=1)=1-0.99^20-20 times 0.01 times 0.99^19 approx 0.0169. $
  (2) 80 台的总故障数 $Y ~ B(80,0.01)$，
  $ P(Y>=4)=1-sum_(k=0)^3 C_80^k 0.01^k 0.99^(80-k) approx 0.0087. $
  可见“共用一个维修组”虽然人数少，但集中调配使大故障的概率反而下降；这是“池化风险”的好处。
]

#example("基因频率的抽样分布")[
  在一个有 $N$ 个个体的群体中，某基因有 $2N$ 个等位基因。设某等位基因的频率为 $p$，随机抽取 $2N$ 个基因，
  求其中恰有 $j$ 个该等位基因的概率。

  #strong[解] 把每个基因看作一次伯努利试验（是该等位基因的概率为 $p$），则
  $ P(X=j)=C_(2N)^j p^j (1-p)^(2N-j), quad j=0,1,dots,2N. $
  这是“基因频率”的抽样分布；当 $p=i/(2N)$ 时，$E X=2N p=i$。
]

#defn("泊松分布")[
  若随机变量 $X$ 的概率函数为
  $ P(X=k) = frac(lambda^k, k!) "e"^(-lambda), quad k=0,1,2,dots, quad lambda>0, $
  则称 $X$ 服从参数为 $lambda$ 的#strong[泊松分布]，记 $X ~ P(lambda)$。
]

#note("泊松分布的众数")[
  由比值 $frac(P(X=k),P(X=k-1))=frac(lambda,k)$ 可知：当 $lambda$ 不是整数时，众数为 $floor(lambda)$；
  当 $lambda$ 为整数时，$k=lambda$ 与 $k=lambda-1$ 同时为众数。
]

#thm("泊松定理（二项分布的泊松近似）")[
  设 $lambda>0$，$n p_n=lambda$（或 $n p_n -> lambda$）。#hl[当 $n$ 很大、$p$ 很小时]，
  $ P(X=k) = C_n^k p_n^k (1-p_n)^(n-k) -> frac(lambda^k, k!) "e"^(-lambda), quad n->oo. $
  即 $B(n,p) approx P(n p)$（$n$ 大、$p$ 小）。
]

#strong[证明]：令 $p_n=lambda/n$，则
$ C_n^k p_n^k (1-p_n)^(n-k) = frac(n(n-1)dots(n-k+1), k!) paren(lambda/n)^k paren(1-lambda/n)^(n-k) $
$ = frac(lambda^k, k!) dot frac(n(n-1)dots(n-k+1), n^k) dot (1-lambda/n)^n (1-lambda/n)^(-k). $
当 $n->oo$ 时，第二个因子 $->1$，$(1-lambda/n)^n -> "e"^(-lambda)$，$(1-lambda/n)^(-k)->1$，故极限为 $lambda^k "e"^(-lambda)/k!$。

#note("泊松分布的实际背景")[
  泊松分布描述“固定时间 / 空间内稀有事件发生的次数”：电话呼入数、邮件数、车站迟到人数、
  放射性粒子数、保险索赔数等。若事件流满足“独立、平稳、稀有”，其计数近似泊松。
]

#example("卢瑟福的 α 粒子实验")[
  1910 年，卢瑟福和盖革观察放射性物质放射的 α 粒子：共观测 2608 次，每次 7.5 秒，共观测到 10094 个 α 粒子，
  平均每次 $lambda=10094/2608=3.87$。用 $X$ 表示 7.5 秒内放射的 α 粒子数，则 $X ~ P(3.87)$。
  观测频率与泊松概率高度吻合：

  #table(
    columns: (auto, auto, auto, auto),
    align: center,
    stroke: 0.5pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([$k$], [观测次数 $m_k$], [频率 $m_k/N$], [$P(Y=k)$]),
    [0], [57], [0.022], [0.021],
    [1], [203], [0.078], [0.081],
    [2], [383], [0.147], [0.156],
    [3], [525], [0.201], [0.201],
    [4], [532], [0.204], [0.195],
    [5], [408], [0.156], [0.151],
    [6], [273], [0.105], [0.097],
    [7], [139], [0.053], [0.054],
    [8], [45], [0.017], [0.026],
    [9], [27], [0.010], [0.011],
    [10+], [16], [0.006], [0.007],
  )
]

#example("交通事故次数")[
  某繁忙汽车站每天有大量汽车通过，每辆汽车在某段时间内出事故的概率为 0.001，该段时间内有 1000 辆汽车通过。
  求事故次数不小于 2 的概率。

  #strong[解] 设 $X$ 为事故次数，$X ~ B(1000,0.001)$。
  $ P(X>=2)=1-P(X=0)-P(X=1)=1-0.999^1000-1000 times 0.001 times 0.999^999 approx 0.264. $
  用泊松近似，$lambda=1000 times 0.001=1$，
  $ P(X>=2) approx 1-"e"^(-1)-"e"^(-1) approx 0.264. $
  两者几乎一致，说明“$n$ 大、$p$ 小”时泊松近似很好用。
]

#defn("超几何分布")[
  设 $N$ 件产品中有 $M$ 件次品，从中#strong[不放回]随机抽取 $n$ 件，$X$ 为抽到的次品数，则
  $ P(X=m) = frac(C_M^m C_(N-M)^(n-m), C_N^n), quad m=0,1,dots,min(M,n). $
  称 $X$ 服从参数为 $N,M,n$ 的#strong[超几何分布]，记 $X ~ H(N,M,n)$。
]

#note("超几何分布与二项分布")[
  当 $N,M -> oo$ 且 $M/N -> p$ 时，$H(N,M,n) approx B(n,p)$。
  直观上，总体很大时“不放回”与“有放回”差别很小。实际抽样中，若样本量不超过总体的 5%，常用二项分布近似超几何分布。
]

#example("导弹发射井")[
  A 国有 100 个发射井，其中 10 个是真的，90 个是假的。敌方要摧毁全部真井，至少需要摧毁多少个发射井，
  才能以 90% 的概率保证真井都被摧毁？

  #strong[解] 设摧毁 $n$ 个井，其中真井数为 $X ~ H(100,10,n)$。要求
  $ P(X=10) = frac(C_10^10 C_90^(n-10), C_100^n) >= 0.9. $
  计算得 $n=99$ 时 $P=0.900$，$n=98$ 时 $P=0.809$，故至少要摧毁 99 个井。
  这说明“真假混杂”极大提高了摧毁成本。
]

#note("超几何分布的众数")[
  若 $X ~ H(N,M,n)$，则使 $P(X=m)$ 最大的 $m$ 为
  $ m = floor(frac((n+1)(M+1), N+2)). $
  与二项分布类似，可由相邻概率比值 $P(X=m)/P(X=m-1)$ 推出。
]

#defn("几何分布")[
  在伯努利试验中，$X$ 表示事件 $A$ #strong[首次出现]所需的试验次数，则
  $ P(X=k) = (1-p)^(k-1) p, quad k=1,2,dots $
  称 $X$ 服从参数为 $p$ 的#strong[几何分布]，记 $X ~ G(p)$。
]

#thm("几何分布的无记忆性")[
  对任意正整数 $m,n$，
  $ P(X>m+n mid X>m) = P(X>n). $
  即“已经失败了 $m$ 次”不影响再等 $n$ 次的概率。证明：
  $ P(X>k)=(1-p)^k $，代入条件概率即可。
]

#defn("帕斯卡分布（负二项分布）")[
  在伯努利试验中，$X$ 表示事件 $A$ 第 $r$ 次成功所需的试验次数，则
  $ P(X=k) = C_(k-1)^(r-1) p^r (1-p)^(k-r), quad k=r,r+1,dots $
  称 $X$ 服从参数为 $r,p$ 的#strong[帕斯卡分布]（负二项分布），记 $X ~ "NB"(r,p)$。
  当 $r=1$ 时退化为几何分布。
]

#note("离散分布的直观区分")[
  + 固定试验次数，数成功次数 $->$ 二项分布；
  + 固定时间 / 空间，数稀有事件次数 $->$ 泊松分布；
  + 不放回抽样，数次品数 $->$ 超几何分布；
  + 等首次成功 $->$ 几何分布；等第 $r$ 次成功 $->$ 帕斯卡分布。
]

#insight("密度不是概率，而是“概率的密度”")[
  $f(x)$ 本身可以大于 1，真正有意义的是 $f(x) dif x approx P(x<X<=x+dif x)$。
  因此：求概率#key[必须积分]；密度不唯一（改有限个点的值不影响分布）；$P(X=x)=0$ 但事件并非不可能。
  连续型与离散型的本质区别：#key[离散用求和，连续用积分]。
]

== 连续型随机变量

#defn("连续型随机变量与密度函数")[
  若随机变量 $X$ 的分布函数 $F(x)$ 可表示为
  $ F(x) = integral_(-oo)^x f(t) dif t, quad x in RR, $
  其中 $f$ 是非负可积函数，则称 $X$ 为#strong[连续型随机变量]，$f$ 为 $X$ 的#strong[概率密度函数]。
]

#thm("密度函数的性质")[
  + $f(x)>=0$；
  + $integral_(-oo)^(+oo) f(x) dif x = 1$；
  + $P(a<X<=b)=F(b)-F(a)=integral_a^b f(x) dif x$；
  + 若 $f$ 在 $x$ 处连续，则 $F'(x)=f(x)$；
  + 对任意 $x$，$P(X=x)=0$，从而
    $ P(a<=X<=b)=P(a<X<=b)=P(a<=X<b)=P(a<X<b). $
]

#note("密度的直观意义")[
  #key[$f(x)$ 不是概率]，而是“概率密度”：$P(x<X<=x+dif x) approx f(x) dif x$。
  因此 $f(x)$ 可以大于 1（只要区间足够短），但 $integral f=1$ 保证总概率为 1。
  连续型随机变量取任一固定值的概率为 0，但这不意味着该值不可能发生——它只是“几乎不可能”。
]

#defn("均匀分布")[
  若 $X$ 的密度为
  $ f(x) = cases(frac(1, b-a) & quad a<=x<=b, 0 & quad "其他"), $
  则称 $X$ 在区间 $[a,b]$ 上服从#strong[均匀分布]，记 $X ~ U(a,b)$。
  分布函数为
  $ F(x) = cases(0 & quad x<a, (x-a)/(b-a) & quad a<=x<b, 1 & quad x>=b). $
]

#defn("指数分布")[
  若 $X$ 的密度为
  $ f(x) = cases(lambda "e"^(-lambda x) & quad x>0, 0 & quad x<=0), quad lambda>0, $
  则称 $X$ 服从参数为 $lambda$ 的#strong[指数分布]，记 $X ~ "Exp"(lambda)$。
  分布函数 $F(x)=1-"e"^(-lambda x)$（$x>0$），生存函数 $S(x)=P(X>x)="e"^(-lambda x)$。
]

#thm("指数分布的无记忆性")[
  设 $X ~ "Exp"(lambda)$，则对任意 $s,t>0$，
  $ P(X>s+t mid X>s) = P(X>t). $
]

#strong[证明]：$P(X>s+t mid X>s)=frac(P(X>s+t),P(X>s))=frac("e"^(-lambda(s+t)),"e"^(-lambda s))="e"^(-lambda t)=P(X>t)$。

#example("指数分布的来源：泊松过程")[
  用 $X_1$ 表示卢瑟福实验中从开始观测到第 1 个 α 粒子出现的等待时间，证明 $X_1 ~ "Exp"(mu)$。

  #strong[解] 设 $N(t)$ 表示时间段 $(0,t]$ 内观测到的 α 粒子数，则 $N(t) ~ P(mu t)$。
  事件 ${X_1>t}$ 等价于 ${N(t)=0}$，故
  $ P(X_1>t)=P(N(t)=0)="e"^(-mu t). $
  于是 $F(t)=1-"e"^(-mu t)$，求导得 $f(t)=mu "e"^(-mu t)$，即 $X_1 ~ "Exp"(mu)$。
  类似地，第 $k$ 个粒子出现的等待时间服从 Gamma 分布（Erlang 分布）。
]

#note("指数分布的应用")[
  指数分布常用于描述“寿命 / 等待时间”：电子元件寿命、设备寿命、动物寿命、用户留存时间、企业生存时间、保险索赔间隔等。
  其“无记忆性”意味着：已经存活了 $s$ 年的设备，再存活 $t$ 年的概率与新生设备相同——这对许多真实设备并不成立，
  因此实际中常用 Weibull 分布修正（见 §2.4）。
]

#defn("Gamma 分布")[
  若 $X$ 的密度为
  $ f(x) = cases(frac(beta^alpha, Gamma(alpha)) x^(alpha-1) "e"^(-beta x) & quad x>0, 0 & quad x<=0), quad alpha>0, beta>0, $
  则称 $X$ 服从参数为 $(alpha,beta)$ 的#strong[Gamma 分布]，记 $X ~ Gamma(alpha,beta)$。
  其中 $Gamma(alpha)=integral_0^(+oo) x^(alpha-1) "e"^(-x) dif x$ 为 Gamma 函数。
]

#thm("Gamma 函数的性质")[
  $ Gamma(alpha+1)=alpha Gamma(alpha), quad Gamma(n)=(n-1)!, quad Gamma(1/2)=sqrt(pi). $
]

#note("Gamma 分布的特例与参数约定")[
  + $alpha=1$ 时，$Gamma(1,beta)="Exp"(beta)$；
  + $alpha=k/2$，$beta=1/2$ 时，$Gamma(k/2,1/2)=chi^2(k)$（自由度为 $k$ 的卡方分布）；
  + 若采用#strong[尺度参数] $theta=1/beta$，密度写成 $frac(1, Gamma(alpha) theta^alpha) x^(alpha-1) "e"^(-x/theta)$，
    此时均值 $alpha theta$、方差 $alpha theta^2$。本笔记统一使用#strong[速率参数] $beta$：
    $ E X=alpha/beta$，$op("Var")(X)=alpha/beta^2$。课件两种写法都出现过，做题时先看密度形式。
]

#example("降雨量与风速")[
  在气象学中，干旱地区的年、季或月降水量常被认为服从 Gamma 分布；指定时间段内的最大风速也常用 Gamma 分布描述。
  Gamma 分布的形状参数 $alpha$ 控制“偏态”，$beta$ 控制“尺度”。
]

#defn("正态分布")[
  若 $X$ 的密度为
  $ f(x) = frac(1, sqrt(2pi) sigma) exp(-frac((x-mu)^2, 2 sigma^2)), quad -oo<x<+oo, $
  则称 $X$ 服从参数为 $(mu,sigma^2)$ 的#strong[正态分布]，记 $X ~ N(mu,sigma^2)$。
  当 $mu=0$，$sigma=1$ 时称为#strong[标准正态分布] $N(0,1)$，其密度记为 $phi(x)$，分布函数记为 $Phi(x)$。
]

#thm("正态密度的性质")[
  + $f(x)$ 关于 $x=mu$ 对称；
  + 在 $x=mu$ 处取最大值 $frac(1, sqrt(2pi) sigma)$；
  + $x->+-oo$ 时 $f(x)->0$；拐点在 $mu+-sigma$；
  + $Phi(-x)=1-Phi(x)$；
  + #strong[标准化]：若 $X ~ N(mu,sigma^2)$，则
    $ Z = frac(X-mu, sigma) ~ N(0,1), $
    从而
    $ P(a<=X<=b) = Phi(frac(b-mu, sigma)) - Phi(frac(a-mu, sigma)). $
]

#thm("正态分布的重要概率")[
  若 $X ~ N(mu,sigma^2)$，则
  $ P(mu-sigma <= X <= mu+sigma) approx 0.6826, $
  $ P(mu-2sigma <= X <= mu+2sigma) approx 0.9544, $
  $ P(mu-3sigma <= X <= mu+3sigma) approx 0.9974. $
  更常用的双侧分位数：
  $ P(mu-1.65sigma <= X <= mu+1.65sigma) approx 0.90, $
  $ P(mu-1.96sigma <= X <= mu+1.96sigma) approx 0.95, $
  $ P(mu-2.57sigma <= X <= mu+2.57sigma) approx 0.99. $
]

#note("3σ 原则与经验法则")[
  #key[“$3sigma$ 原则”]：#hl[正态变量几乎必然落在] $(mu-3sigma,mu+3sigma)$ 内，超出者可视为异常。
  对一组数据 ${x_1,dots,x_n}$，若近似正态，则
  $overline(x) +- s$ 约含 68% 数据，$overline(x) +- 2s$ 约含 95%，$overline(x) +- 3s$ 约含 99.7%。
]

#example("温度调节器")[
  将一台温度调节器放在贮存液体的容器内，调节器设定在 $d degree "C"$，液体温度 $X$ 服从 $N(d,0.5^2)$。
  (1) 若 $d=90$，求 $X<89$ 的概率；(2) 要求液体温度至少为 80 度的概率不低于 0.99，问 $d$ 至少为多少？

  #strong[解] (1) $P(X<89)=Phi((89-90)/0.5)=Phi(-2)=1-Phi(2)=0.0228$。
  (2) 要求 $P(X>80)>=0.99$，即 $P(X<=80)<=0.01$，标准化：
  $ Phi((80-d)/0.5) <= 0.01. $
  查表得 $Phi(-2.327)=0.01$，故 $(80-d)/0.5 <= -2.327$，解得
  $ d >= 80 + 2.327 times 0.5 = 81.1635. $
  所以 $d$ 至少约为 $81.16 degree "C"$。
]

#example("机床加工的合格率")[
  某机床加工某种部件，其长度 $X ~ N(10, 36 times 10^(-6))$，规定长度在 $10 +- 0.01$ 内为合格品。
  求该机床生产一件部件为合格品的概率。

  #strong[解] 此处 $sigma^2=36 times 10^(-6)$，故 $sigma=6 times 10^(-3)=0.006$。
  $ P(10-0.01<=X<=10+0.01) = Phi(frac(0.01,0.006)) - Phi(frac(-0.01,0.006)) = Phi(1.67)-Phi(-1.67) = 2Phi(1.67)-1 approx 0.905. $
  合格率只有约 90.5%，说明该机床的精度有待提高。
]

#example("既不离散也不连续：截断数据")[
  设 $X ~ "Exp"(lambda)$ 表示某种指标的潜在真值，但仪器最大只能测量 42；当 $X>42$ 时仪器爆表，
  实际观测值记为 $Y=min(X,42)$。求 $Y$ 的分布。

  #strong[解] $Y$ 在 $[0,42)$ 上连续，但在 $42$ 处有概率堆积：
  $ P(Y=42)=P(X>=42)="e"^(-42 lambda) != 0. $
  故 $Y$ 既不是离散型（有连续取值），也不是连续型（$P(Y=42)>0$）。
  其分布函数为
  $ F_Y(y) = cases(0 & quad y<0, 1-"e"^(-lambda y) & quad 0<=y<42, 1 & quad y>=42). $
  这类分布称为#strong[混合型分布]。它提醒我们：离散 / 连续二分并不覆盖所有随机变量。
]

#method("求 Y=g(X) 分布的三条路")[
  + #strong[离散型]：列表——把 $x_i$ 映射为 $g(x_i)$，相同 $y$ 的概率相加。
  + #strong[连续型，单调]：公式 $f_Y(y)=f_X(g^(-1)(y)) abs((dif g^(-1)(y))/(dif y))$，或先求 $F_Y$ 再求导。
  + #strong[连续型，非单调]：分布函数法最稳；微分法要#key[解方程 $g(x)=y$ 的全部根并求和]：
    $ f_Y(y)=sum_j f_X(x_j(y)) abs((dif x_j(y))/(dif y)). $
  #strong[检查]：$integral f_Y(y) dif y=1$，且 $f_Y(y)>=0$。
]

== 随机变量函数的分布

#strong[问题]：已知 $X$ 的分布，求 $Y=g(X)$ 的分布。分三种情形。

#defn("离散型：列表合并")[
  若 $X$ 的可能取值为 $x_1,x_2,dots$，概率为 $p_1,p_2,dots$，则 $Y=g(X)$ 的可能取值为 $g(x_1),g(x_2),dots$。
  对每个可能值 $y_j$，把所有满足 $g(x_i)=y_j$ 的概率相加：
  $ P(Y=y_j) = sum_(i: g(x_i)=y_j) P(X=x_i). $
]

#example("离散型函数分布")[
  设 $X$ 的分布律为

  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    align: center,
    stroke: 0.5pt + rgb("#C9D3E0"),
    table.header([$X$], [$-2$], [$-1$], [$0$], [$1$], [$2$], [$3$]),
    [$P$], [0.2], [0.2], [0.3], [0.1], [0.1], [0.1],
  )
  求 $Y=X^2$ 的分布律。

  #strong[解] $Y$ 的取值为 $0,1,4,9$。
  $ P(Y=0)=P(X=0)=0.3, $
  $ P(Y=1)=P(X=-1)+P(X=1)=0.2+0.1=0.3, $
  $ P(Y=4)=P(X=-2)+P(X=2)=0.2+0.1=0.3, $
  $ P(Y=9)=P(X=3)=0.1. $
  故 $Y$ 的分布律为 $P(Y=0)=0.3$，$P(Y=1)=0.3$，$P(Y=4)=0.3$，$P(Y=9)=0.1$。
]

#defn("连续型：分布函数法")[
  先求 $Y$ 的分布函数：
  $ F_Y(y)=P(Y<=y)=P(g(X)<=y)=P(X in {x: g(x)<=y}), $
  再对 $y$ 求导得密度 $f_Y(y)=F_Y'(y)$。这是#strong[最通用]的方法，适用于单调与非单调 $g$。
]

#thm("单调变换的密度公式")[
  设 $X$ 的密度为 $f_X$，$y=g(x)$ 严格单调且可导，反函数 $x=h(y)=g^(-1)(y)$ 可导，则
  $ f_Y(y) = f_X(h(y)) abs(h'(y)) = f_X(g^(-1)(y)) abs(frac(dif g^(-1)(y), dif y)). $
]

#defn("微分法（课件推荐）")[
  把“$Y=y$”翻译成“$X$ 落在若干个点 / 小区间”：
  $ P(Y=y) = P(g(X)=y) = sum_j P(X=x_j(y)), $
  其中 $x_j(y)$ 是方程 $g(x)=y$ 的全部实根。对每个根作一阶近似
  $ P(X=x_j(y)) approx f_X(x_j(y)) abs(dif x_j(y)), $
  于是
  $ f_Y(y) dif y = sum_j f_X(x_j(y)) abs(frac(dif x_j(y), dif y)) dif y, $
  即
  $ f_Y(y) = sum_j f_X(x_j(y)) abs(frac(dif x_j(y), dif y)). $
  单调情形只有一个根，即回到上面的公式。
]

#example("标准化")[
  设 $X ~ N(mu,sigma^2)$，求 $Z=(X-mu)/sigma$ 的密度。

  #strong[解] $g(x)=(x-mu)/sigma$ 严格增，反函数 $x=sigma z+mu$，$dif x/dif z=sigma$。故
  $ f_Z(z) = f_X(sigma z+mu) sigma = frac(1,sqrt(2pi)) "e"^(-z^2/2), $
  即 $Z ~ N(0,1)$。
]

#example("线性变换")[
  设 $X ~ N(mu,sigma^2)$，$Y=a X+b$（$a!=0$）。求 $Y$ 的分布。

  #strong[解] 反函数 $x=(y-b)/a$，$|dif x/dif y|=1/|a|$。故
  $ f_Y(y) = frac(1,|a|) f_X(frac(y-b,a)) = frac(1,sqrt(2pi)|a|sigma) exp(-frac((y-b-a mu)^2, 2 a^2 sigma^2)), $
  即
  $ Y ~ N(a mu+b, a^2 sigma^2). $
  结论：正态变量经线性变换仍服从正态分布。
]

#example("Weibull 分布")[
  设 $X ~ "Exp"(1)$，定义 $Y=(X/a)^(1/b)$（$a>0,b>0$），求 $Y$ 的密度。

  #strong[解] 反函数 $x=a y^b$，$dif x/dif y=a b y^(b-1)$。由 $f_X(x)="e"^(-x)$（$x>0$）得
  $ f_Y(y) = "e"^(-a y^b) a b y^(b-1), quad y>0. $
  称 $Y$ 服从参数为 $(a,b)$ 的#strong[Weibull 分布]，记 $Y ~ W(a,b)$。
  Weibull 分布常用于寿命数据；形状参数 $b$ 可刻画“早期失效 / 随机失效 / 耗损失效”。
]

#example("对数正态分布")[
  设 $X ~ N(mu,sigma^2)$，$Y="e"^X$，求 $Y$ 的密度。

  #strong[解] 反函数 $x=ln y$，$dif x/dif y=1/y$（$y>0$）。故
  $ f_Y(y) = frac(1,sqrt(2pi) sigma y) exp(-frac((ln y-mu)^2, 2 sigma^2)), quad y>0. $
  称 $Y$ 服从参数为 $(mu,sigma^2)$ 的#strong[对数正态分布]，记 $Y ~ "LN"(mu,sigma^2)$。
  它常用于股价、收入、城市人口等“右偏、取正值”的数据。
]

#example("卡方分布（自由度 1）")[
  设 $X ~ N(0,1)$，$Y=X^2$，求 $Y$ 的密度。

  #strong[解] 方程 $x^2=y$ 有两个根 $x_1=sqrt(y)$，$x_2=-sqrt(y)$（$y>0$），且 $|dif x/dif y|=1/(2sqrt(y))$。由微分法，
  $ f_Y(y) = phi(sqrt(y)) frac(1,2sqrt(y)) + phi(-sqrt(y)) frac(1,2sqrt(y)) = frac(1,sqrt(2pi)) y^(-1/2) "e"^(-y/2), quad y>0. $
  这正是 $Gamma(1/2,1/2)=chi^2(1)$ 的密度。
]

#example("非单调变换：Y=sin X")[
  设 $X$ 的密度为 $f_X(x)=2x/pi^2$（$0<x<pi$），定义 $Y=sin X$，求 $Y$ 的密度。

  #strong[解] 当 $y in (0,1)$ 时，方程 $sin x=y$ 在 $(0,pi)$ 内有两个根
  $ x_1=arcsin y, quad x_2=pi-arcsin y, $
  且 $|dif x/dif y|=1/sqrt(1-y^2)$。故
  $ f_Y(y) = frac(2 arcsin y, pi^2) frac(1,sqrt(1-y^2)) + frac(2(pi-arcsin y), pi^2) frac(1,sqrt(1-y^2)) = frac(2, pi sqrt(1-y^2)), quad 0<y<1. $
  注意两个根都必须计入；若只算一个根，就会漏掉一半概率。
]

#thm("连续型随机变量函数的分布：一般步骤")[
  + 确定 $Y$ 的取值范围；
  + 写出 $F_Y(y)=P(g(X)<=y)$，把 ${g(X)<=y}$ 化为关于 $X$ 的区间 / 集合；
  + 用 $X$ 的密度积分求 $F_Y(y)$；
  + 对 $y$ 求导得 $f_Y(y)$（在不可导点可任意规定密度值）。
]

#method("算期望的三条路（按优先级）")[
  + #strong[直接用性质]：线性性 $op("E")(sum a_i X_i)=sum a_i op("E")X_i$（#key[不需要独立]）、$op("E")(a X+b)=a op("E")X+b$。
  + #strong[用 LOTUS]：$op("E") g(X)=sum g(x_k)p_k$ 或 $integral g(x)f(x) dif x$，不必先求 $Y=g(X)$ 的分布。
  + #strong[回到定义]：只有前两条都失效时才用定义；先检查绝对收敛（期望是否存在）。
  #strong[决策顺序]：性质 > LOTUS > 定义。看到“和”先拆成指示变量；看到“平方 / 乘积”先展开。
]

== 数学期望

#defn("离散型随机变量的数学期望")[
  设离散型随机变量 $X$ 的分布律为 $P(X=x_k)=p_k$，$k=1,2,dots$。若
  $ sum_(k=1)^oo |x_k| p_k < +oo, $
  则称
  $ op("E")(X) = sum_(k=1)^oo x_k p_k $
  为 $X$ 的#strong[数学期望]（期望 / 均值）。
]

#defn("连续型随机变量的数学期望")[
  设连续型随机变量 $X$ 的密度为 $f(x)$。若
  $ integral_(-oo)^(+oo) |x| f(x) dif x < +oo, $
  则称
  $ op("E")(X) = integral_(-oo)^(+oo) x f(x) dif x $
  为 $X$ 的数学期望。
]

#warn("期望存在性")[
  定义中的#strong[绝对收敛]条件不可省。若 $sum |x_k| p_k$ 或 $integral |x| f$ 发散，
  则称期望#strong[不存在]。例如柯西分布（密度 $1/(pi(1+x^2))$）的 $integral |x| f(x) dif x$ 发散，故其期望不存在；
  不能把 $integral x f(x) dif x$ 的“主值”当作期望。
]

#note("期望的直观意义")[
  #hl[期望是“以概率为权的加权平均”]，是随机变量取值的#strong[中心位置]。
  物理上，若把单位质量按密度 $f$ 分布在数轴上，$E X$ 就是重心。
]

#example("分赌本问题（Pascal）")[
  甲、乙两人各出赌金 50 法郎，约定五局三胜者赢得全部 100 法郎。当甲胜 2 局、乙胜 1 局时，赌博被迫中止。
  问如何分赌金才公平？

  #strong[解] 若继续赌两局，结果有四种等可能：甲甲、甲乙、乙甲、乙乙。
  只有“乙乙”时乙先到 3 胜，其余三种甲先到 3 胜。故甲最终获胜的概率为 $3/4$，乙为 $1/4$。
  公平分配应按获胜概率：
  $ "甲得" 100 times frac(3,4)=75, quad "乙得" 100 times frac(1,4)=25. $
  这就是“期望”思想的雏形：按未来收益的概率加权平均分配。
]

#thm("随机变量函数的期望（LOTUS）")[
  设 $Y=g(X)$。
  + 若 $X$ 离散，$P(X=x_k)=p_k$，则
    $ op("E")(g(X)) = sum_k g(x_k) p_k; $
  + 若 $X$ 连续，密度为 $f_X$，则
    $ op("E")(g(X)) = integral_(-oo)^(+oo) g(x) f_X(x) dif x. $
  #key[只需 $g(X)$ 的期望存在，不必先求 $Y$ 的分布]。
]

#example("二项分布的 E[X(X−1)]")[
  设 $X ~ B(n,p)$，求 $E[X(X-1)]$。

  #strong[解] 直接用 LOTUS：
  $ E[X(X-1)] = sum_(k=0)^n k(k-1) C_n^k p^k q^(n-k). $
  利用 $k(k-1)C_n^k=n(n-1)C_(n-2)^(k-2)$，令 $j=k-2$，得
  $ E[X(X-1)] = n(n-1)p^2 sum_(j=0)^(n-2) C_(n-2)^j p^j q^(n-2-j) = n(n-1)p^2. $
  于是 $E X^2=E[X(X-1)]+E X=n(n-1)p^2+n p$，从而 $op("Var")(X)=n p(1-p)$。
]

#table(
  columns: (auto, auto, auto),
  align: (left, center, center),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([分布], [记号], [$op("E")(X)$]),
  [0–1 分布], [$B(1,p)$], [$p$],
  [二项分布], [$B(n,p)$], [$n p$],
  [泊松分布], [$P(lambda)$], [$lambda$],
  [几何分布], [$G(p)$], [$1/p$],
  [超几何分布], [$H(N,M,n)$], [$n M/N$],
  [均匀分布], [$U(a,b)$], [$(a+b)/2$],
  [指数分布], [$"Exp"(lambda)$], [$1/lambda$],
  [正态分布], [$N(mu,sigma^2)$], [$mu$],
  [Gamma 分布], [$Gamma(alpha,beta)$], [$alpha/beta$],
)

#thm("数学期望的性质")[
  + $E(C)=C$（$C$ 为常数）；
  + $E(a X+b)=a E(X)+b$；
  + #strong[线性性]：$E(X+Y)=E(X)+E(Y)$，推广 $E(sum_i a_i X_i)=sum_i a_i E(X_i)$ #key[（无需独立）]；
  + #strong[单调性]：若 $X<=Y$，则 $E X<=E Y$；
  + $|E X|<=E|X|$；
  + 若 $X,Y$ 独立，则 $E(X Y)=E X E Y$，推广到有限个独立变量之积；
  + 若 $E|X|=0$，则 $P(X=0)=1$。
]

#thm("Markov 不等式")[
  设 $X$ 非负，则对任意 $c>0$，
  $ P(X>=c) <= frac(E X, c). $
  一般地，$P(|X|>=c)<=E|X|/c$。
]

#example("赌场中的期望")[
  在澳门赌场，庄家从 6 副（每副 52 张）扑克中随机发给你两张。若两张是一对，庄家赔你 10 倍赌注；否则你输掉赌注。
  若下注 100 元，你每局期望赢多少？

  #strong[解] 设 $X$ 为一局获利，$a=100$。6 副牌共 312 张，每个点数有 24 张。两张是一对的概率为
  $ P(X=10a) = frac(13 C_24^2, C_312^2) = frac(13 times 276, 48516) approx 0.074. $
  故
  $ E X = 10a times 0.074 - a times (1-0.074) = -0.186 a = -18.6 "(元)". $
  若只用一副牌，则 $P("对子")=13 C_4^2/C_52^2=78/1326 approx 0.0588$，期望为 $-35.29$ 元。赌场永远占优。
]

#example("投资决策")[
  某人有 10 万元，投资某项目：成功概率 30%，可获利 8 万元；失败概率 70%，将损失 2 万元。
  若存入银行，同期利率 5%。问是否投资？

  #strong[解] 投资的期望获利：
  $ E X = 8 times 0.3 - 2 times 0.7 = 1 "(万元)". $
  存银行的获利为 $10 times 0.05=0.5$ 万元。若只按期望决策，应投资。
  但投资风险更大，实际决策还需考虑风险偏好（方差）。
]

#example("分组验血")[
  在人数很多的团体中普查某种疾病，需抽检 $N$ 个人的血。有两种方法：
  (1) 逐人化验，需 $N$ 次；
  (2) 每 $k$ 人一组，混合化验。若混合血为阴性，则这 $k$ 人只需 1 次；若为阳性，再对这 $k$ 人逐个化验，共需 $k+1$ 次。
  设每人血呈阳性的概率为 $p$，各人独立。求每组平均化验次数，并选择最优 $k$。

  #strong[解] 设 $X$ 为每组每人的化验次数。$k$ 人混合血为阴性的概率为 $q^k$（$q=1-p$），此时每人分摊 $1/k$ 次；
  阳性概率为 $1-q^k$，此时每人分摊 $(k+1)/k$ 次。故
  $ E X = frac(1,k) q^k + frac(k+1,k)(1-q^k) = 1 - q^k + frac(1,k). $
  选择 $k$ 使 $E X<1$ 且最小，即 $q^k > 1/k$。例如 $p=0.01$ 时，最优 $k$ 约为 11。
]

#example("截断数据的期望")[
  设 $X ~ "Exp"(lambda)$，$lambda=1/37$，但仪器最大只能测量 42，实际观测 $Y=min(X,42)$。求 $E Y$。

  #strong[解]
  $ E Y = integral_0^42 x lambda "e"^(-lambda x) dif x + 42 P(X>=42). $
  由分部积分，$integral_0^42 x lambda "e"^(-lambda x) dif x = frac(1,lambda)(1-"e"^(-42lambda)) - 42 "e"^(-42lambda)$。故
  $ E Y = frac(1,lambda)(1-"e"^(-42lambda)) = 37(1-"e"^(-42/37)) approx 25.1. $
  “截断”把超过 42 的观测都压到 42，导致期望被低估（真实均值 37）。
]

#example("生产多少件产品")[
  某公司研发新产品，估计售出一件可获利 $m$ 元，积压一件则损失 $n$ 元。设销售量 $Y ~ "Exp"(1/theta)$，
  问应生产多少件，才能使利润的期望最大？

  #strong[解] 设生产 $x$ 件，利润函数为
  $ Q_x(Y) = cases(m Y - n(x-Y) & quad Y<x, m x & quad Y>=x). $
  于是
  $ E Q_x(Y) = integral_0^x [m y - n(x-y)] frac(1,theta) "e"^(-y/theta) dif y + integral_x^(+oo) m x frac(1,theta) "e"^(-y/theta) dif y. $
  对 $x$ 求导并令其为零：
  $ frac(dif,dif x) E Q_x(Y) = (m+n) "e"^(-x/theta) - n = 0, $
  解得
  $ x^* = theta ln frac(m+n,n). $
  这就是“报童模型”的连续版本：最优产量由收益 / 损失比决定。
]

#example("报童问题（离散版）")[
  某报童每天潜在需求 $X ~ P(lambda)$。每卖出一份报纸赚 $a$ 元，卖不掉退回则每份赔 $b$ 元。
  若每天购进 $n$ 份，求期望利润，并给出最优进货量。

  #strong[解] 实际卖出量 $Y=min(X,n)$，利润
  $ Q_n(Y) = cases(a Y - b(n-Y) & quad Y<n, a n & quad Y=n). $
  由 $E Q_n = a E Y - b(n-E Y) = (a+b)E Y - b n$，而
  $ E Y = sum_(k=0)^(n-1) k P(X=k) + n P(X>=n). $
  计算增量 $E Q_(n+1)-E Q_n$ 可得：当 $P(X<=n)<a/(a+b)$ 时增加进货有利，故最优 $n$ 是满足
  $ P(X<=n) >= frac(a,a+b) $
  的最小整数。这就是离散报童模型的临界分位数法则。
]

#example("机场停站次数")[
  一架飞机载有 20 位乘客，旅途中有 10 个车站可以下客。若到达某站没有乘客下车，就不停车。
  设每位乘客在各站下车等可能且相互独立。求停站次数 $X$ 的期望。

  #strong[解] 令 $X_i$ 表示第 $i$ 站是否有人下车。无人下车的概率为 $(9/10)^20$，故
  $ P(X_i=1)=1-(9/10)^20, quad E X_i = 1-(9/10)^20. $
  由线性性，
  $ E X = sum_(i=1)^10 E X_i = 10(1-(9/10)^20) approx 8.784. $
  这里不需要独立性求期望，只需要线性性；独立性用于求方差。
]

#example("比值期望")[
  设 $X_1,dots,X_n$ 独立同分布，期望存在。证明对任意 $k<=n$，
  $ E(frac(sum_(i=1)^k X_i, sum_(i=1)^n X_i)) = frac(k,n). $
  #strong[提示] 由对称性，每个 $X_i$ 在总和中的“平均份额”相同，故每个的期望份额为 $1/n$；前 $k$ 个共 $k/n$。
]

#example("单位圆上的平均半径")[
  设 $(X,Y)$ 在单位圆 $D={x^2+y^2<=1}$ 上均匀分布，求 $E sqrt(X^2+Y^2)$。

  #strong[解] 联合密度 $f(x,y)=1/pi$（圆面积 $pi$）。故
  $ E R = integral.double_D sqrt(x^2+y^2) frac(1,pi) dif x dif y = frac(1,pi) integral_0^(2pi) integral_0^1 r dot r dif r dif theta = frac(1,pi) dot 2pi dot frac(1,3) = frac(2,3). $
]

#example("负二项分布的期望与方差")[
  设 $X ~ "NB"(k,p)$（第 $k$ 次成功所需的试验次数）。把 $X$ 写成 $k$ 个独立几何变量之和：
  $ X=G_1+dots+G_k$，其中 $G_i ~ G(p)$ 表示第 $i-1$ 次成功到第 $i$ 次成功之间的等待次数。
  则
  $ E X = frac(k,p), quad op("Var")(X) = frac(k(1-p), p^2). $
]

#method("方差计算与比较")[
  + #strong[公式优先]：#hl[$op("Var")(X)=op("E")(X^2)-(op("E")X)^2$]；先算 $op("E")(X^2)$ 再减。
  + #strong[性质化简]：$op("Var")(a X+b)=a^2 op("Var")(X)$；独立时 $op("Var")(sum X_i)=sum op("Var")(X_i)$。
  + #strong[比较稳定性]：期望相同看方差；方差越小越集中。
  + #strong[理论估计]：Chebyshev $P(|X-op("E")X|>=epsilon)<=op("Var")(X)/epsilon^2$。
]

== 方差

#defn("方差与标准差")[
  设 $X$ 的期望存在。若 $E(X-E X)^2$ 存在，则称
  $ op("Var")(X) = E(X-E X)^2 $
  为 $X$ 的#strong[方差]，称 $sqrt(op("Var")(X))$ 为#strong[标准差]。
  方差刻画随机变量取值围绕期望的#strong[离散程度]。
]

#thm("方差的计算公式")[
  $ op("Var")(X) = E(X^2) - (E X)^2. $
]

#example("两位射手的稳定性")[
  甲、乙两射手的命中环数分布为：

  #table(
    columns: (auto, auto, auto, auto),
    align: center,
    stroke: 0.5pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([环数], [8], [9], [10]),
    [甲的概率], [0.1], [0.8], [0.1],
    [乙的概率], [0.3], [0.4], [0.3],
  )
  两人的期望都是 9，但
  $ op("Var")("甲") = 0.1(8-9)^2+0.8(9-9)^2+0.1(10-9)^2 = 0.2, $
  $ op("Var")("乙") = 0.3(8-9)^2+0.4(9-9)^2+0.3(10-9)^2 = 0.6. $
  甲的方差小，发挥更稳定。若只比期望，无法区分两人；方差提供了第二层信息。
]

#table(
  columns: (auto, auto, auto),
  align: (left, center, center),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([分布], [记号], [$op("Var")(X)$]),
  [0–1 分布], [$B(1,p)$], [$p q$],
  [二项分布], [$B(n,p)$], [$n p q$],
  [泊松分布], [$P(lambda)$], [$lambda$],
  [几何分布], [$G(p)$], [$q/p^2$],
  [超几何分布], [$H(N,M,n)$], [$n p q (N-n)/(N-1)$],
  [均匀分布], [$U(a,b)$], [$(b-a)^2/12$],
  [指数分布], [$"Exp"(lambda)$], [$1/lambda^2$],
  [正态分布], [$N(mu,sigma^2)$], [$sigma^2$],
  [Gamma 分布], [$Gamma(alpha,beta)$], [$alpha/beta^2$],
)

#text(size: 9pt)[超几何分布的方差式中 $p=M/N$，$q=1-p$。]

#thm("方差的性质")[
  + $op("Var")(C)=0$；
  + $op("Var")(a X+b)=a^2 op("Var")(X)$，$op("Var")(a X)=a^2 op("Var")(X)$；
  + 对任意常数 $C$，$op("Var")(X)<=E(X-C)^2$，等号当且仅当 $C=E X$；
  + 若 $op("Var")(X)=0$，则 $P(X=E X)=1$（几乎处处为常数）；
  + $op("Var")(X+-Y)=op("Var")(X)+op("Var")(Y)+-2 op("Cov")(X,Y)$；若 $X,Y$ 独立，则
    $ op("Var")(X+-Y)=op("Var")(X)+op("Var")(Y). $
]

#strong[证明 $op("Var")(X)<=E(X-C)^2$]：
$ E(X-C)^2 &= E[(X-E X)+(E X-C)]^2 \
&= op("Var")(X) + 2(E X-C) E(X-E X) + (E X-C)^2 \
&= op("Var")(X) + (E X-C)^2 >= op("Var")(X). $
等号当且仅当 $C=E X$。

#thm("Chebyshev 不等式")[
  设 $op("Var")(X)$ 存在，则对任意 $epsilon>0$，
  $ P(|X-E X|>=epsilon) <= frac(op("Var")(X), epsilon^2). $
  等价地，$P(|X-E X|<epsilon) >= 1 - op("Var")(X)/epsilon^2$。
]

#strong[证明（连续型）]：
$ op("Var")(X) = integral_(-oo)^(+oo) (x-E X)^2 f(x) dif x >= integral_({|x-E X|>=epsilon}) (x-E X)^2 f(x) dif x >= epsilon^2 P(|X-E X|>=epsilon). $

#note("Chebyshev 不等式的用途")[
  #hl[它不依赖具体分布]，只用到期望和方差，因此适用于任意分布；但界通常较松。
  例如 $P(|X-mu|>=3sigma)<=1/9 approx 0.111$，而正态分布的实际概率只有约 0.0027。
]

#example("Pareto 分布：厚尾")[
  设 $X$ 服从 Pareto 分布，密度为
  $ f(x) = k theta^k x^(-(k+1)), quad x>=theta, quad k>0, theta>0. $
  求 $E X$ 与 $op("Var")(X)$。

  #strong[解]
  $ E X = integral_theta^(+oo) x k theta^k x^(-(k+1)) dif x = k theta^k integral_theta^(+oo) x^(-k) dif x = frac(k theta, k-1), quad k>1. $
  类似地，
  $ E X^2 = frac(k theta^2, k-2), quad k>2, $
  故
  $ op("Var")(X) = frac(k theta^2, (k-1)^2(k-2)), quad k>2. $
  当 $1<k<=2$ 时均值存在但方差不存在；当 $k<=1$ 时均值也不存在。
  Pareto 分布是#strong[厚尾分布]的典型：其尾概率 $P(X>x)$ 按幂函数衰减，比指数分布、正态分布慢得多，
  极端值出现的频率远高于正态假设。
]

== 其它数字特征

#defn("矩")[
  设 $X$ 的 $k$ 阶矩存在。
  + $k$ 阶#strong[原点矩]：$alpha_k=E(X^k)$；
  + $k$ 阶#strong[中心矩]：$beta_k=E(X-E X)^k$。
  显然 $alpha_1=E X$，$beta_2=op("Var")(X)$。
]

#defn("分位数")[
  设连续型随机变量 $X$ 的分布函数为 $F(x)$，对 $0<alpha<1$，若
  $ F(q_alpha)=P(X<=q_alpha)=alpha, $
  则称 $q_alpha$ 为 $F$ 的 $alpha$ #strong[下分位数]。$alpha=0.5$ 时称为#strong[中位数]。
  对离散型，分位数定义为满足 $P(X<=q)>=alpha$ 的最小 $q$（广义逆）。
]

#defn("偏度与峰度")[
  + #strong[偏度系数]：
    $ A = frac(E(X-E X)^3, [op("Var")(X)]^(3/2)) = E(X^*)^3, $
    其中 $X^*=(X-E X)/sqrt(op("Var")(X))$。$A>0$ 右偏，$A<0$ 左偏。
  + #strong[峰度系数]：
    $ B = frac(E(X-E X)^4, [op("Var")(X)]^2) - 3 = E(X^*)^4 - 3. $
    正态分布 $B=0$；$B>0$ 尖峰厚尾，$B<0$ 平峰。
]

#table(
  columns: (auto, auto, auto),
  align: center,
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([分布], [偏度 $A$], [峰度 $B$]),
  [$N(0,1)$], [0], [0],
  [$"Exp"(lambda)$], [2], [6],
)

#extend("本章到后续")[
  + #strong[正态 → 中心极限定理]：大量独立因素叠加近似正态，是第四章 CLT 的核心；也是 t / $chi^2$ / F 分布的基础。
  + #strong[指数 / Gamma → 泊松过程]：第 $k$ 个事件等待时间服从 $Gamma(k,lambda)$，是排队论、可靠性、生存分析的起点。
  + #strong[期望 / 方差 → 统计推断]：样本均值、样本方差、置信区间、假设检验都在算这两个量。
  + #strong[厚尾分布]：Pareto 等厚尾分布提醒“方差不存在”时正态近似失效，金融风险中尤重要。
]

== 本章方法总结

#strong[求分布的五步法]：
+ 明确 $X$ 的类型（离散 / 连续 / 混合）；
+ 离散：列出所有取值并逐一算概率，检查 $sum p_k=1$；
+ 连续：先求 $F(x)$，再求导得 $f(x)$，检查 $integral f=1$；
+ 函数分布：优先用分布函数法；单调时用公式，非单调时“分根求和”；
+ 数字特征：优先用 LOTUS 与线性性，避免先求分布。

#strong[常见分布识别表]：

#table(
  columns: (auto, 1.2fr, 1.2fr),
  align: (left, left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([场景], [离散模型], [连续模型]),
  [固定次数计成功数], [二项 $B(n,p)$], [—],
  [固定时间 / 空间计稀有事件], [泊松 $P(lambda)$], [—],
  [不放回抽样计次品], [超几何 $H(N,M,n)$], [—],
  [等首次 / 第 $r$ 次成功], [几何 / 帕斯卡], [—],
  [等距取值], [—], [均匀 $U(a,b)$],
  [等待时间 / 寿命（无记忆）], [—], [指数 $"Exp"(lambda)$],
  [多个等待时间之和], [—], [Gamma / Erlang],
  [测量误差 / 大量独立因素叠加], [—], [正态 $N(mu,sigma^2)$],
)

#strong[易错点]：
+ 期望不存在时仍强行计算；
+ 求函数分布时漏掉非单调的第二个根；
+ 把 $f(x)$ 当成概率，忘记乘 $dif x$；
+ 方差公式忘记减 $(E X)^2$，或 $op("Var")(a X+b)$ 漏掉 $a^2$；
+ 认为“独立”是 $E(X Y)=E X E Y$ 的必要条件（实际独立是充分条件，不独立也可能成立）；
