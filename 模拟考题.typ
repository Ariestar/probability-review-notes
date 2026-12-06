#import "template.typ": *

#set page(paper: "a4", margin: (x: 2cm, y: 2.2cm), numbering: "1")
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.8em, spacing: 1.0em)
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
  #text(size: 24pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[前三章模拟考题]
  #v(0.6em)
  #text(size: 12pt, fill: blue)[A / B 两卷 · 附答案与评分要点]
  #v(0.4em)
  #text(size: 9.5pt, fill: rgb("#7A8699"))[wolllf · https://github.com/Ariestar]
]

= 题型套路总结（不限于本卷）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  做题先判断三件事：#key[随机试验是什么]、#key[一个变量还是多个变量]、#key[题目问的是概率、分布还是数字特征]。
  下面按“题面信号 → 模型 → 固定步骤 → 常见陷阱”整理；括号内是本卷对应题号，但套路适用于所有同类题。
]

== 一张总决策表

#table(
  columns: (1.5fr, 1.1fr, 2.2fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题面信号], [对应模型], [第一动作]),
  [“任取、随机抽取、等可能”], [古典概型], [定样本空间，数样本点],
  [“区域、时刻、长度、面积”], [几何概型], [设变量，画区域，算度量],
  [“已知……条件下”], [条件概率], [缩小样本空间到已知事件],
  [“分情况、由原因推结果”], [全概率公式], [找完备事件组，不重不漏],
  [“已知结果，反推原因”], [贝叶斯公式], [先验 × 似然，再归一化],
  [“独立重复 $n$ 次”], [伯努利 / 二项], [数成功次数，用 $C_n^k p^k q^(n-k)$],
  [“首次成功、第 $r$ 次成功”], [几何 / 负二项], [等待时间分布],
  [“固定时间 / 空间内稀有事件”], [泊松], [验证 $n$ 大 $p$ 小，定 $lambda$],
  [“不放回抽次品”], [超几何], [组合数分母 $C_N^n$],
  [“连续取值、密度、$F(x)$”], [一维连续], [积分求概率 / 期望],
  [“两个变量、联合分布”], [二维联合], [画支撑域，求边缘 / 条件],
  [“和、商、max、min、函数”], [函数分布], [卷积 / 公式 / 雅可比],
  [“协方差、相关系数”], [数字特征], [算 $op("E")X,op("E")Y,op("E")(X Y)$],
)

== 古典概型与几何概型

#method("古典概型：四步定胜负")[
  + #strong[定样本空间]：一次试验是什么？样本点有限吗？
  + #strong[判等可能]：每个样本点等可能吗？不等就换模型或改条件概率。
  + #strong[计数]：先判“有序 / 无序、有放回 / 无放回”，再选 $A_n^m,C_n^m,n^m$ 或多组组合。
  + #strong[算比]：$P(A)=|A|/|Omega|$，检查 $0<=P<=1$。
]

#table(
  columns: (1.4fr, 1.2fr, 2.3fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([典型模型], [计数对象], [易错点]),
  [摸球（有放回 / 无放回）], [每次独立 / 组合], [有放回用 $n^m$，无放回用排列或组合],
  [分房 / 生日], [球可重复进杯], [人是“球”，天是“杯”],
  [抽签 / 排队], [位置排列], [抽签公平，不必逐人算],
  [配对 / 信封], [错排], [用容斥 $sum (-1)^(k-1)\/k!$],
  [分组], [多组组合], [组有编号要乘 $k!$，无编号要除],
)

#method("几何概型：三步画图")[
  + #strong[设变量]：把“随机时刻 / 随机点 / 随机位置”翻译成坐标 $(x,y)$。
  + #strong[画区域]：写出 $Omega$ 与事件 $G$ 的不等式，画图定边界。
  + #strong[算度量]：$P=m(G)/m(Omega)$（长度 / 面积 / 体积）。
  #strong[陷阱]：“随机取”的机制必须明确；会面问题注意绝对值 $|x-y|<=t$；分段区域要拆开积分。
]

#drill("古典 + 几何")[
  (1) 袋中 4 红 3 白，任取 3 球，求恰有 2 红 1 白的概率。
  (2) 在 $[0,1]$ 上独立均匀取两个数 $x,y$，求 $x+y<=1/2$ 的概率。

  #text(fill: rgb("#7A8699"))[答案：(1) $C_4^2 C_3^1/C_7^3=18/35$；(2) 面积比 $frac(1,2)(1/2)^2=1/8$。]
]

== 条件概率、全概率、贝叶斯、独立性

#method("先画树，再套公式")[
  + #strong[条件概率]：$P(B mid A)=P(A B)/P(A)$，把样本空间缩到 $A$；注意 $P(B mid A) != P(A mid B)$。
  + #strong[乘法公式]：$P(A B)=P(A)P(B mid A)$；多阶段用 $P(A_1)P(A_2 mid A_1)dots$。
  + #strong[全概率]：按“原因 / 阶段 / 类别”找完备事件组 $A_i$，$P(B)=sum_i P(A_i)P(B mid A_i)$。
  + #strong[贝叶斯]：$P(A_i mid B)=frac(P(A_i)P(B mid A_i),sum_j P(A_j)P(B mid A_j))$；先验 × 似然，分母归一化。
  + #strong[独立]：$P(A B)=P(A)P(B)$；“至少一个”用 $1-product(1-p_i)$。
]

#warn("四个高频坑")[
  + 把 $P(A mid B)$ 与 $P(B mid A)$ 写反；
  + 全概率的划分有交或漏掉一种情况；
  + 把“互斥”当“独立”（正概率下互斥一定不独立）；
  + 多事件只验证两两独立，忘了验证所有子集的乘积。
]

#method("贝叶斯题的固定写法")[
  + 设原因 $A_1,dots,A_n$（完备事件组），结果 $B$；
  + 写先验 $P(A_i)$ 与似然 $P(B mid A_i)$；
  + 分母用全概率公式算 $P(B)$；
  + 分子 $P(A_i)P(B mid A_i)$，相除得后验；
  + 若再做一次检测，把上次后验当新先验（序贯更新）。
]

#drill("条件概率与贝叶斯")[
  两台机器产量分别占 60%、40%，次品率分别 3%、5%。任取一件产品。
  (1) 求它是次品的概率；(2) 已知是次品，求它来自第一台机器的概率。

  #text(fill: rgb("#7A8699"))[答案：(1) $0.6 times 0.03+0.4 times 0.05=0.038$；(2) $0.018/0.038=9/19$。]
]

== 一维随机变量与分布

#method("看到“求分布”先分型")[
  + #strong[离散型]：列分布律表，$sum p_k=1$；$F(x)$ 是阶梯，跳跃高度 $p_k$。
  + #strong[连续型]：密度 $f(x)>=0$，$integral f=1$；$P(a<X<=b)=integral_a^b f$；$F'=f$。
  + #strong[混合型]：既有连续部分又有概率堆积（如 $Y=min(X,42)$），不能硬套离散或连续。
]

#method("求分布函数 / 密度的模板")[
  + 分段：按支撑域端点把 $x$ 分段；
  + 每段用 $F(x)=P(X<=x)$ 积分或求和；
  + 检查右连续、$F(-oo)=0,F(+oo)=1$；
  + 连续段内求导得 $f$，不可导点密度可任意规定。
]

#table(
  columns: (1.3fr, 2.3fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题面信号], [首选分布 / 方法]),
  [固定次数数成功], [二项 $B(n,p)$],
  [固定时间 / 空间数稀有事件], [泊松 $P(lambda)$],
  [不放回抽样数某类], [超几何 $H(N,M,n)$],
  [等首次 / 第 $r$ 次成功], [几何 / 负二项],
  [区间上等可能], [均匀 $U(a,b)$],
  [无记忆等待 / 寿命], [指数 $"Exp"(lambda)$],
  [多个等待时间之和], [Gamma / Erlang],
  [测量误差 / 独立因素叠加], [正态 $N(mu,sigma^2)$],
)

#drill("一维连续型")[
  设 $X$ 的密度为 $f(x)=c x^2$（$0<x<1$）。
  (1) 求 $c$；(2) 求 $P(X<1/2)$；(3) 求 $op("E")X$ 与 $op("Var")(X)$。

  #text(fill: rgb("#7A8699"))[答案：(1) $c=3$；(2) $1/8$；(3) $op("E")X=3/4$，$op("E")X^2=3/5$，$op("Var")(X)=3/80$。]
]

== 随机变量函数的分布

#method("四条路线，按题选路")[
  + #strong[离散型]：把 $x_i$ 映射为 $g(x_i)$，相同 $y$ 的概率相加。
  + #strong[连续、单调]：公式 $f_Y(y)=f_X(g^(-1)(y)) abs((dif g^(-1)(y))/(dif y))$，或先求 $F_Y$ 再求导。
  + #strong[连续、非单调]：解 $g(x)=y$ 的全部根 $x_j(y)$，分别乘雅可比后相加：
    $ f_Y(y)=sum_j f_X(x_j(y)) abs((dif x_j(y))/(dif y)). $
  + #strong[和 / 商 / 极值]：和用卷积，商用 $integral abs(y) f(y z,y) dif y$，极值用 $F^n$ 与 $1-(1-F)^n$。
]

#warn("函数分布的三个检查")[
  + 是否漏掉非单调的第二个根？
  + 雅可比是否取了绝对值？
  + 求出的密度积分是否为 1、是否非负？
]

#drill("函数分布")[
  设 $X ~ U(0,1)$，求 $Y=-ln X$ 的密度。

  #text(fill: rgb("#7A8699"))[答案：$Y ~ "Exp"(1)$，$f_Y(y)="e"^(-y)$（$y>0$）。也可用 $F_Y(y)=1-"e"^(-y)$ 求导。]
]

== 二维随机向量

#method("二维离散：表格法")[
  + 画列联表，检查 $sum p_(i j)=1$；
  + 行和 / 列和得边缘；
  + 条件 $p_(i|j)=p_(i j)/p_(dot j)$；
  + 独立逐格验证 $p_(i j)=p_(i dot)p_(dot j)$；
  + 函数 $Z=g(X,Y)$ 合并相同取值。
]

#method("二维连续：先画支撑域")[
  + 由 $f(x,y)>0$ 写不等式，画区域 $D$；
  + 边缘：固定一个变量，对另一个积分；
  + 条件：$f_(X|Y)=f/f_Y$，分母是边缘密度；
  + 独立：$f=f_X f_Y$ 且支撑域为直积；
  + 区域概率：$integral.double_G f$，先画 $G$ 再定限。
]

#warn("二维题的五个坑")[
  + 积分限写错（不画图最容易错）；
  + 支撑域不是矩形却硬判独立；
  + 条件密度分母用成联合密度；
  + 边缘分布反推联合分布；
  + 变换时雅可比方向写反。
]

#drill("二维联合与条件")[
  设 $(X,Y)$ 的密度为 $f(x,y)=2$（$0<y<x<1$）。求 $f_(Y|X)(y|x)$ 与 $op("E")(Y mid X=x)$。

  #text(fill: rgb("#7A8699"))[答案：$f_X(x)=2x$，故 $f_(Y|X)(y|x)=1/x$（$0<y<x$）；$op("E")(Y mid X=x)=x/2$。]
]

== 二维函数的分布

#method("和、商、极值、变换：四把工具")[
  + #strong[和]：离散卷积 / 连续卷积；独立时 $f_(X+Y)=f_X * f_Y$。
  + #strong[商]：$f_(X/Y)(z)=integral abs(y) f(y z,y) dif y$。
  + #strong[极值]：$F_max=[F]^n$，$F_min=1-[1-F]^n$；联合极值 $g(u,v)=f(u,v)+f(v,u)$。
  + #strong[变换]：一一映射 $y=g(x)$，反解 $x=g^{-1}(y)$，$q(y)=f(g^{-1}(y)) abs(J)$。
]

#method("变量变换四步")[
  + 写变换并确认一一对应；
  + 反解旧变量；
  + 算雅可比 $J=partial(x)\/partial(y)$，取绝对值；
  + 代公式并写值域，检查积分为 1。
]

#drill("二维函数的分布")[
  设 $X,Y$ 独立且都服从 $U(0,1)$，$Z=max(X,Y)$。求 $f_Z(z)$ 与 $op("E")Z$。

  #text(fill: rgb("#7A8699"))[答案：$F_Z(z)=z^2$，$f_Z(z)=2z$（$0<z<1$）；$op("E")Z=2/3$。]
]

== 数字特征与相关性

#method("期望：三条路按优先级")[
  + 性质：线性性 $op("E")(sum a_i X_i)=sum a_i op("E")X_i$（无需独立）；
  + LOTUS：$op("E")g(X)=sum g(x_k)p_k$ 或 $integral g(x)f(x) dif x$；
  + 定义：前两条都不行才用，先检查绝对收敛。
]

#method("方差、协方差、相关系数")[
  + $op("Var")(X)=op("E")(X^2)-(op("E")X)^2$；$op("Var")(a X+b)=a^2op("Var")(X)$；
  + 独立时 $op("Var")(X+Y)=op("Var")X+op("Var")Y$；
  + $op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y$，双线性展开；
  + $rho=op("Cov")\/(sigma_X sigma_Y)$，$|rho|<=1$；$|rho|=1$ 几乎必然线性；
  + #key[不相关只表示没有线性关系，不等于独立]（二元正态除外）。
]

#method("条件期望与全期望")[
  + 先求条件密度 $f_(X|Y)=f/f_Y$，再 $op("E")(X mid Y=y)=integral x f_(X|Y)(x|y) dif x$；
  + 全期望：$op("E")X=op("E")[op("E")(X mid Y)]$；
  + 应用题（库存、保险、排队）先固定一个变量，再对另一个求条件期望。
]

#drill("数字特征")[
  设 $op("Var")(X)=1$，$op("Var")(Y)=4$，$op("Cov")(X,Y)=1$。求 $op("Var")(2X-Y+3)$。

  #text(fill: rgb("#7A8699"))[答案：$4op("Var")X+op("Var")Y-4op("Cov")(X,Y)=4+4-4=4$。]
]

== 证明题套路

#table(
  columns: (1.3fr, 2.4fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([证明目标], [固定套路]),
  [概率等式 / 不等式], [拆成互斥事件，用可列可加；或德摩根转化],
  [独立性], [验证 $P(A B)=P(A)P(B)$；补事件用 $P(A overline(B))=P(A)-P(A B)$],
  [分布函数性质], [单调用概率单调；右连续用上连续；极限用可列可加],
  [期望 / 方差等式], [展开 + 线性性；独立时交叉项为 0],
  [不等式], [Markov / Chebyshev / Cauchy–Schwarz；构造非负变量],
  [几乎必然为常数], [$op("Var")(X)=0 => P(X=op("E")X)=1$],
)

#drill("证明题")[
  设 $P(A)=1$。证明：$A$ 与任意事件 $B$ 独立。

  #text(fill: rgb("#7A8699"))[提示：$P(A B)=P(B)-P(overline(A) B)$，而 $P(overline(A))=0$，故 $P(A B)=P(B)=P(A)P(B)$。]
]

== 最后 60 秒检查清单

#block(fill: rgb("#FBF6EC"), stroke: 0.5pt + rgb("#D8C9A8"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 概率是否在 $[0,1]$？所有概率 / 密度是否归一？
  + 连续型是否用了积分，离散型是否用了求和？
  + 条件概率方向、全概率划分、贝叶斯分母是否正确？
  + 独立性是否验证了所有子集？支撑域是否直积？
  + 卷积是否用了独立条件？分段点是否覆盖完整？
  + 雅可比是否取绝对值？变换后值域是否写全？
  + 协方差为 0 是否被误当成独立？
]

= A 卷（基础，100 分）

#qhead(1, 10)[
  袋中有 5 个球，其中 3 红 2 白。不放回地依次取两球，每次取一球。
  (1) 求两球同色的概率；(2) 已知第一球是红球，求第二球是白球的概率。
]

#qhead(2, 15)[
  甲、乙、丙三台机床生产同一种零件，产量分别占 50%、30%、20%，次品率分别为 1%、2%、4%。
  从总产品中任取一件。
  (1) 求它是次品的概率；(2) 若已知它是次品，求它来自乙机床的概率。
]

#qhead(3, 20)[
  设连续型随机变量 $X$ 的密度为
  $ f(x) = cases(c x(1-x) & quad 0<x<1, 0 & quad "其他"). $
  (1) 求常数 $c$；(2) 求分布函数 $F(x)$；(3) 求 $P(0.2<X<0.8)$；(4) 求 $op("E")X$ 与 $op("Var")(X)$。
]

#qhead(4, 20)[
  设二维随机向量 $(X,Y)$ 的联合密度为
  $ f(x,y) = cases(2 & quad 0<y<x<1, 0 & quad "其他"). $
  (1) 求边缘密度 $f_X,f_Y$；(2) 判断 $X,Y$ 是否独立；
  (3) 求 $P(X+Y<1)$；(4) 求 $op("Cov")(X,Y)$。
]

#qhead(5, 15)[
  设 $X,Y$ 相互独立，均服从 $U(0,1)$，令 $Z=X+Y$。
  (1) 求 $Z$ 的密度；(2) 求 $P(Z<=0.5)$；(3) 求 $op("E")Z$ 与 $op("Var")(Z)$。
]

#qhead(6, 10)[
  设 $X ~ N(1,4)$，$Y ~ N(2,9)$，相关系数 $rho_(X Y)=0.5$。求
  (1) $op("E")(2X-Y+1)$；(2) $op("Var")(2X-Y+1)$。
]

#qhead(7, 10)[
  设 $A,B$ 为两个事件，且 $P(A)>0$，$P(B)>0$。证明：若 $A,B$ 独立，则 $A$ 与 $overline(B)$ 独立。
]

#pagebreak()
== A 卷答案与评分要点

#answer[
  #strong[1.] (1) 样本点总数 $C_5^2=10$。同色：$C_3^2+C_2^2=3+1=4$，故 $P=2/5$。
  (2) 第一球红后，袋中剩 2 红 2 白，故 $P=2/4=1/2$。
  #emph[评分：每问 5 分，未说明“不放回”扣 1 分。]
]

#answer[
  #strong[2.] 设 $D$＝“次品”，$B_1,B_2,B_3$ 为三台机床。
  (1) 全概率公式：
  $ P(D)=0.5 times 0.01+0.3 times 0.02+0.2 times 0.04=0.005+0.006+0.008=0.019. $
  (2) 贝叶斯公式：
  $ P(B_2 mid D)=frac(0.3 times 0.02,0.019)=frac(6,19) approx 0.316. $
  #emph[评分：全概率 7 分，贝叶斯 8 分；分母必须用全概率。]
]

#answer[
  #strong[3.] (1) $integral_0^1 c x(1-x) dif x=c/6=1$，故 $c=6$。
  (2) $x<=0$ 时 $F=0$；$0<x<1$ 时
  $ F(x)=integral_0^x 6t(1-t) dif t=3x^2-2x^3; $
  $x>=1$ 时 $F=1$。
  (3) $P(0.2<X<0.8)=F(0.8)-F(0.2)=0.896-0.104=0.792$。
  (4) $op("E")X=integral_0^1 6x^2(1-x) dif x=1/2$；$op("E")X^2=integral_0^1 6x^3(1-x) dif x=3/10$，故 $op("Var")(X)=3/10-1/4=1/20$。
]

#answer[
  #strong[4.] (1) 对固定的 $x in (0,1)$，$y$ 从 0 到 $x$：
  $ f_X(x)=integral_0^x 2 dif y=2x; $
  对固定的 $y in (0,1)$，$x$ 从 $y$ 到 1：
  $ f_Y(y)=integral_y^1 2 dif x=2(1-y). $
  (2) $f(x,y)=2 != 4x(1-y)=f_X(x)f_Y(y)$，故不独立。
  (3) 区域 $0<y<x<1$ 且 $x+y<1$ 的面积为 $1/4$，故 $P=2 times 1/4=1/2$。
  (4) $op("E")X=2/3$，$op("E")Y=1/3$，$op("E")(X Y)=1/4$，故
  $ op("Cov")(X,Y)=1/4-(2/3)(1/3)=1/36. $
]

#answer[
  #strong[5.] (1) 由卷积，
  $ f_Z(z)=cases(z & quad 0<z<1, 2-z & quad 1<=z<2, 0 & quad "其他"). $
  (2) $P(Z<=0.5)=integral_0^0.5 z dif z=1/8$。
  (3) $op("E")Z=1$，$op("Var")(Z)=1/6$（也可由 $op("Var")(X)+op("Var")(Y)=1/12+1/12$）。
]

#answer[
  #strong[6.] $op("Cov")(X,Y)=rho sigma_X sigma_Y=0.5 times 2 times 3=3$。
  (1) $op("E")(2X-Y+1)=2 times 1-2+1=1$。
  (2)
  $ op("Var")(2X-Y+1)=4op("Var")X+op("Var")Y-4op("Cov")(X,Y)=16+9-12=13. $
]

#answer[
  #strong[7.] 由独立性 $P(A B)=P(A)P(B)$。则
  $ P(A overline(B))=P(A)-P(A B)=P(A)-P(A)P(B)=P(A)(1-P(B))=P(A)P(overline(B)). $
  故 $A$ 与 $overline(B)$ 独立。
  #emph[评分：写出 $P(A overline(B))=P(A)-P(A B)$ 得 4 分，代入独立性得 4 分，结论 2 分。]
]

#pagebreak()
= B 卷（提高，100 分）

#qhead(1, 10)[
  甲、乙两人约定在 $[0,60]$ 分钟内到达某地，先到者等候 15 分钟。设两人到达时刻相互独立且在 $[0,60]$ 上均匀分布。
  求两人能会面的概率。
]

#qhead(2, 15)[
  某疾病在人群中的患病率为 1%。检测方法的灵敏度为 95%（患病者检测阳性），特异度为 90%（未患病者检测阴性）。
  某人检测结果为阳性，求他确实患病的概率。
]

#qhead(3, 20)[
  设二维随机向量 $(X,Y)$ 的联合密度为
  $ f(x,y)=cases(8x y & quad 0<x<y<1, 0 & quad "其他"). $
  (1) 求边缘密度 $f_X,f_Y$；(2) 判断独立性；(3) 求 $P(X+Y<1)$；(4) 求 $op("E")(X Y)$。
]

#qhead(4, 15)[
  设 $X,Y$ 独立且都服从 $"Exp"(1)$。令 $U=X+Y$，$V=X/(X+Y)$。
  (1) 求 $(U,V)$ 的联合密度；(2) 判断 $U,V$ 是否独立，并写出各自的分布。
]

#qhead(5, 15)[
  设 $X_1,dots,X_n$ 独立同分布，均服从 $U(0,1)$。令 $Y=max X_i$，$Z=min X_i$。
  (1) 求 $Y,Z$ 的密度；(2) 求 $op("E")Y,op("E")Z$ 与 $op("E")(Y-Z)$。
]

#qhead(6, 15)[
  设 $(X,Y)$ 服从二元正态分布，$mu_X=1,mu_Y=2,sigma_X=2,sigma_Y=3,rho=0.5$。
  (1) 求 $op("E")(X mid Y=5)$ 与 $op("Var")(X mid Y=5)$；
  (2) 求 $P(X>2 mid Y=5)$（用 $Phi$ 表示）。
]

#qhead(7, 10)[
  设 $X,Y$ 的方差存在。证明：若 $X,Y$ 独立，则
  $ op("Var")(X+Y)=op("Var")(X)+op("Var")(Y). $
]

#pagebreak()
== B 卷答案与评分要点

#answer[
  #strong[1.] 设到达时刻为 $x,y$，样本空间为 $60^2$ 的正方形；会面区域 $|x-y|<=15$。
  不会面的两个三角形总面积 $2 times frac(1,2)(45)^2=45^2$，故
  $ P=1-frac(45^2,60^2)=1-frac(9,16)=frac(7,16). $
]

#answer[
  #strong[2.] 设 $A$＝患病，$B$＝阳性。$P(A)=0.01$，$P(B mid A)=0.95$，$P(B mid overline(A))=0.10$。
  $ P(A mid B)=frac(0.01 times 0.95,0.01 times 0.95+0.99 times 0.10) approx 0.0876. $
  即阳性者中约 8.8% 真患病；基率低导致假阳性占多数。
]

#answer[
  #strong[3.] (1) 对固定 $x in (0,1)$，$y$ 从 $x$ 到 1：
  $ f_X(x)=integral_x^1 8x y dif y=4x(1-x^2); $
  对固定 $y in (0,1)$，$x$ 从 0 到 $y$：
  $ f_Y(y)=integral_0^y 8x y dif x=4y^3. $
  (2) $f != f_X f_Y$，不独立。
  (3) 区域 $0<x<y<1$ 且 $x+y<1$：$0<y<1/2$ 时 $0<x<y$；$1/2<=y<1$ 时 $0<x<1-y$。故
  $ P=integral_0^(1/2) integral_0^y 8x y dif x dif y + integral_(1/2)^1 integral_0^(1-y) 8x y dif x dif y = frac(1,16)+frac(5,48)=frac(1,6). $
  (4) $op("E")(X Y)=integral_0^1 integral_0^y 8x^2 y^2 dif x dif y=integral_0^1 frac(8,3)y^5 dif y=frac(4,9). $
]

#answer[
  #strong[4.] (1) 反解 $x=u v,y=u(1-v)$，$|J|=u$，故
  $ g(u,v)="e"^(-u) u, quad u>0, 0<v<1. $
  (2) 可分解为 $u "e"^(-u)$ 与 $1$ 的乘积，故 $U,V$ 独立；$U ~ Gamma(2,1)$，$V ~ U(0,1)$。
]

#answer[
  #strong[5.] (1) $F_Y(y)=y^n$，$f_Y(y)=n y^(n-1)$（$0<y<1$）；$F_Z(z)=1-(1-z)^n$，$f_Z(z)=n(1-z)^(n-1)$（$0<z<1$）。
  (2)
  $ op("E")Y=frac(n,n+1), quad op("E")Z=frac(1,n+1), quad op("E")(Y-Z)=frac(n-1,n+1). $
]

#answer[
  #strong[6.] 二元正态条件：
  $ X mid Y=5 ~ N(mu_X+rho frac(sigma_X,sigma_Y)(5-mu_Y), sigma_X^2(1-rho^2)). $
  代入得
  $ op("E")(X mid Y=5)=1+0.5 times frac(2,3) times 3=2, quad op("Var")(X mid Y=5)=4(1-0.25)=3. $
  (2) $P(X>2 mid Y=5)=1-Phi(0)=1/2$。
]

#answer[
  #strong[7.] $op("Var")(X+Y)=op("Var")X+op("Var")Y+2op("Cov")(X,Y)$。
  由独立得 $op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y=0$，故结论成立。
  #emph[评分：展开 4 分，独立推协方差为 0 得 4 分，结论 2 分。]
]
