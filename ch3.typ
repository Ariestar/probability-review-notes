#import "template.typ": *

= 第三章 多维随机向量

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：从一维走向多维——用联合分布函数 / 联合分布律 / 联合密度描述 $(X,Y)$ 的整体规律；
    由联合分布求边缘分布、条件分布；判断独立性；求多元函数的分布（卷积、变换、极值）；最后用协方差、相关系数刻画变量间的线性关联。
    核心提醒：#key[联合分布决定一切，边缘分布一般不能反推联合分布]。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.55fr, 0.6fr, 2.25fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [联合分布函数 / 密度], [★★★], [求 $F$、求 $f$、矩形概率],
    [边缘分布], [★★★], [行和 / 列和、积分求边缘],
    [条件分布], [★★★], [#hl[条件密度] / 条件分布律、连续贝叶斯],
    [独立性], [★★★], [判断独立、分解密度 / 分布律],
    [和的分布与卷积], [★★★], [离散卷积、连续卷积、可加性],
    [变量变换], [★★], [雅可比、线性变换、极坐标],
    [极值 / 商的分布], [★★], [$F^n$、$1-(1-F)^n$、商公式],
    [多元正态], [★★], [性质、条件分布、$rho=0$],
    [协方差 / 相关系数], [★★★], [计算、#hl[不相关]与独立],
  )
]

#insight("本章一句话")[
  #key[联合分布是全部信息]：边缘、条件、独立、函数的分布、协方差都由它推出；
  反之，#key[边缘分布不能反推联合分布]。做题先问“已知的是联合、边缘还是条件？”
]

== 联合分布函数

#defn("随机向量")[
  设 $X_1(omega),dots,X_k(omega)$ 是定义在同一样本空间 $(Omega,cal(F),P)$ 上的随机变量，
  则称 $(X_1,dots,X_k)$ 构成一个 $k$ #strong[元随机向量]。
  当 $k=2$ 时称为#strong[二元随机向量]，记 $(X,Y)$。
]

#defn("联合分布函数")[
  称
  $ F(x_1,dots,x_k) = P(X_1<=x_1, dots, X_k<=x_k) $
  为随机向量 $(X_1,dots,X_k)$ 的#strong[联合分布函数]。
  二元情形记
  $ F(x,y) = P(X<=x, Y<=y), quad (x,y) in RR^2. $
]

#thm("联合分布函数的性质（二元）")[
  + 对每个变量单调不减；
  + 对每个变量右连续；
  + $F(x,-oo)=F(-oo,y)=0$，$F(+oo,+oo)=1$；
  + #strong[#hl[矩形不等式]]：对任意 $a<=b$，$c<=d$，
    $ P(a<X<=b, c<Y<=d) = F(b,d)-F(b,c)-F(a,d)+F(a,c) >= 0. $
  反之，满足这四条的函数必是某个二元随机向量的联合分布函数。
]

#example("反例：F(x,y)=1{x+y≥0} 不是联合分布函数")[
  令
  $ F(x,y) = cases(1 & quad x+y>=0, 0 & quad x+y<0). $
  它关于 $x,y$ 单调不减、右连续，且 $F(-oo,y)=F(x,-oo)=0$，$F(+oo,+oo)=1$。
  但取 $a=c=-0.5$，$b=d=1$，则
  $ F(1,1)-F(1,-0.5)-F(-0.5,1)+F(-0.5,-0.5) = 1-1-1+0 = -1 < 0, $
  违反矩形不等式。故它不是联合分布函数。
  #strong[教训]：边缘性质（单调、右连续、极限）不足以保证二维相容性，矩形不等式是关键。
]

#defn("边缘分布函数")[
  设 $(X,Y)$ 的联合分布函数为 $F(x,y)$，则
  $ F_X(x) = P(X<=x) = P(X<=x, Y<=+oo) = F(x,+oo), $
  $ F_Y(y) = P(Y<=y) = F(+oo,y). $
  称 $F_X,F_Y$ 为关于 $X$、$Y$ 的#strong[边缘分布函数]。
]

#note("联合与边缘的关系")[
  联合分布 $F$ 可以唯一确定边缘分布 $F_X,F_Y$；反之，#hl[已知边缘分布一般不能确定联合分布]
  （不同的相依结构可以有相同的边缘）。这是本章最重要的“信息不对称”。
]

#method("二维离散：表格法")[
  + #strong[画表]：行是 $X$ 的取值，列是 $Y$ 的取值，格子里填 $p_(i j)$；先检查 $sum p_(i j)=1$。
  + #strong[求边缘]：行和 $p_(i dot)$、列和 $p_(dot j)$，写在表的最右列 / 最下行。
  + #strong[判独立]：逐格检查 $p_(i j)=p_(i dot)p_(dot j)$；#key[只要有一格不等就不独立]。
  + #strong[求条件]：$p_(i|j)=p_(i j)/p_(dot j)$，固定一列后重新归一化。
  + #strong[求函数]：把 $(x_i,y_j)$ 映射为 $z=g(x_i,y_j)$，相同 $z$ 的概率相加。
]

== 二维离散型随机向量

#defn("联合分布律")[
  若 $(X,Y)$ 的可能取值为有限或可列个 $(x_i,y_j)$，则称 $(X,Y)$ 为#strong[二维离散型随机向量]。
  称
  $ p_(i j) = P(X=x_i, Y=y_j), quad i,j=1,2,dots $
  为#strong[联合分布律]，满足 $p_(i j)>=0$，$sum_(i,j) p_(i j)=1$。
  常用列联表表示：

  #align(center)[
    #table(
      columns: (auto, auto, auto, auto, auto, auto),
      align: center,
      stroke: 0.5pt + rgb("#C9D3E0"),
      fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
      table.header([$p_(i j)$], [$y_1$], [$y_2$], [$dots$], [$y_j$], [$p_(i dot)$]),
      [$x_1$], [$p_11$], [$p_12$], [$dots$], [$p_(1 j)$], [$p_(1 dot)$],
      [$x_2$], [$p_21$], [$p_22$], [$dots$], [$p_(2 j)$], [$p_(2 dot)$],
      [$dots$], [$dots$], [$dots$], [$dots$], [$dots$], [$dots$],
      [$p_(dot j)$], [$p_(dot 1)$], [$p_(dot 2)$], [$dots$], [$p_(dot j)$], [1],
    )
  ]
]

#thm("边缘分布律")[
  $ p_(i dot) = P(X=x_i) = sum_j p_(i j), quad p_(dot j) = P(Y=y_j) = sum_i p_(i j). $
  即对行 / 列求和。
]

#thm("离散型随机向量独立的充要条件")[
  $ X,Y "独立" <==> P(X=x_i, Y=y_j)=P(X=x_i)P(Y=y_j), quad forall i,j, $
  即
  $ p_(i j) = p_(i dot) p_(dot j), quad forall i,j. $
]

#example("掷硬币三次")[
  把一枚均匀硬币抛掷三次。设 $X$ 为正面出现的次数，$Y$ 为正面次数与反面次数之差的绝对值，求 $(X,Y)$ 的分布律。

  #strong[解] 三次结果共 8 个等可能样本点。
  + $X=0$（全反）：$Y=|0-3|=3$，1 个样本点；
  + $X=1$：$Y=|1-2|=1$，3 个样本点；
  + $X=2$：$Y=|2-1|=1$，3 个样本点；
  + $X=3$：$Y=|3-0|=3$，1 个样本点。
  故 $(X,Y)$ 的可能取值为 $(0,3),(1,1),(2,1),(3,3)$，分布律为
  $ P(0,3)=1/8, quad P(1,1)=3/8, quad P(2,1)=3/8, quad P(3,3)=1/8. $
  边缘分布：$X ~ B(3,1/2)$；$Y$ 取 1 的概率 $6/8$，取 3 的概率 $2/8$。
  由于 $P(0,3)=1/8 != P(X=0)P(Y=3)=(1/8)(2/8)$，$X,Y$ 不独立。
]

#example("含参数的列联表")[
  已知 $(X,Y)$ 的联合分布律为

  #table(
    columns: (auto, auto, auto, auto),
    align: center,
    stroke: 0.5pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([$X \\ Y$], [1], [2], [3]),
    [1], [$1/6$], [$1/9$], [$1/18$],
    [2], [$1/3$], [$alpha$], [$beta$],
  )
  (1) 求 $alpha,beta$ 满足的条件；(2) 若 $X,Y$ 独立，求 $alpha,beta$。

  #strong[解] (1) 所有概率非负且和为 1：
  $ alpha>0, quad beta>0, quad frac(2,3)+alpha+beta=1. $
  (2) 先求边缘：
  $ p_(1 dot)=1/6+1/9+1/18=1/3, quad p_(2 dot)=1/3+alpha+beta=2/3, $
  $ p_(dot 1)=1/6+1/3=1/2, quad p_(dot 2)=1/9+alpha, quad p_(dot 3)=1/18+beta. $
  由独立性 $p_(1 2)=p_(1 dot)p_(dot 2)$ 得 $1/9=(1/3)(1/9+alpha)$，故 $alpha=2/9$。
  由 $p_(1 3)=p_(1 dot)p_(dot 3)$ 得 $1/18=(1/3)(1/18+beta)$，故 $beta=1/9$。
  检验：$p_(2 2)=p_(2 dot)p_(dot 2)=(2/3)(1/3)=2/9=alpha$，$p_(2 3)=(2/3)(1/6)=1/9=beta$，一致。
]

#example("微信广告：泊松分裂")[
  设手机在 $[0,t]$ 内收到的微信数 $N ~ P(lambda t)$。每条微信是否为广告与其他微信独立，
  是广告的概率为 $p$。求：
  (a) 已知收到 $n$ 条微信，其中广告数 $K$ 的分布；(b) 当 $p=0.35$、$n=8$ 时最可能的广告数；
  (c) $[0,t]$ 内广告微信数 $K$ 的分布；(d) $lambda t=11.5$，$p=0.35$ 时最可能的广告数。

  #strong[解] (a) 已知 $N=n$，每条独立地以概率 $p$ 为广告，故 $K mid N=n ~ B(n,p)$：
  $ P(K=k mid N=n)=C_n^k p^k (1-p)^(n-k). $
  (b) $K mid N=8 ~ B(8,0.35)$，众数为 $floor((8+1) times 0.35)=floor(3.15)=3$。
  (c) 由全概率公式，
  $ P(K=k)=sum_(n=k)^oo P(N=n) C_n^k p^k (1-p)^(n-k) = frac((lambda t p)^k, k!) "e"^(-lambda t p), $
  即 $K ~ P(lambda t p)$。
  (d) $lambda t p=11.5 times 0.35=4.025$，众数为 $floor(4.025)=4$。
  #strong[结论]：泊松过程经“独立稀疏化”后仍是泊松过程；广告与非广告微信数相互独立，分别为 $P(lambda t p)$ 与 $P(lambda t(1-p))$。
]

#example("三项分布")[
  设 $A,B,C$ 为完备事件组，$P(A)=p_1$，$P(B)=p_2$，$P(C)=p_3$。独立重复试验 $n$ 次，
  用 $X_1,X_2,X_3$ 分别表示 $A,B,C$ 发生的次数，则
  $ P(X_1=i, X_2=j, X_3=k) = frac(n!, i! j! k!) p_1^i p_2^j p_3^k, quad i+j+k=n. $
  求 $X_1$ 与 $(X_1,X_2)$ 的边缘分布。

  #strong[解] $X_1 ~ B(n,p_1)$；$(X_1,X_2)$ 的边缘为
  $ P(X_1=i, X_2=j) = frac(n!, i! j! (n-i-j)!) p_1^i p_2^j (p_1+p_2)^(n-i-j), quad i+j<=n. $
  这是“把 $C$ 与 $A union B$ 合并”后的三项分布。
]

#method("二维连续：积分法（先画支撑域）")[
  + #strong[画支撑域]：由 $f(x,y)>0$ 写不等式，画出区域 $D$；这是所有积分限的来源。
  + #strong[求边缘]：固定 $x$，对 $y$ 积分得 $f_X(x)$；固定 $y$，对 $x$ 积分得 $f_Y(y)$。
  + #strong[求概率]：$P((X,Y) in G)=integral.double_G f(x,y) dif x dif y$，先画 $G$ 再定限。
  + #strong[判独立]：验证 $f(x,y)=f_X(x)f_Y(y)$ 几乎处处成立；#key[支撑域必须是直积]。
  + #strong[检查]：$integral.double f=1$，边缘积分为 1。
]

== 二维连续型随机向量

#defn("联合密度函数")[
  若存在非负函数 $f(x,y)$，使得
  $ F(x,y) = integral_(-oo)^x integral_(-oo)^y f(u,v) dif v dif u, quad (x,y) in RR^2, $
  则称 $(X,Y)$ 为#strong[二维连续型随机向量]，$f$ 为#strong[联合密度函数]。
]

#thm("联合密度的性质")[
  + $f(x,y)>=0$；
  + $integral_(-oo)^(+oo) integral_(-oo)^(+oo) f(x,y) dif x dif y = 1$；
  + 对任意可测区域 $G$，
    $ P((X,Y) in G) = integral.double_G f(x,y) dif x dif y; $
  + 若 $f$ 在 $(x,y)$ 连续，则
    $ frac(partial^2 F(x,y), partial x partial y) = f(x,y). $
]

#defn("区域上的均匀分布")[
  设区域 $D$ 的面积为 $S_D$（有限正数），若 $(X,Y)$ 的密度为
  $ f(x,y) = cases(1/S_D & quad (x,y) in D, 0 & quad "其他"), $
  则称 $(X,Y)$ 在 $D$ 上服从#strong[均匀分布]。
  此时对任意 $G subset D$，$P((X,Y) in G)=S_G/S_D$——这就是二维几何概型。
]

#thm("边缘密度")[
  $ f_X(x) = integral_(-oo)^(+oo) f(x,y) dif y, quad f_Y(y) = integral_(-oo)^(+oo) f(x,y) dif x. $
  边缘分布函数：$F_X(x)=integral_(-oo)^x f_X(u) dif u$。
]

#thm("连续型随机向量独立的充要条件")[
  $ X,Y "独立" <==> #key[$f(x,y)=f_X(x) f_Y(y)$] quad "几乎处处成立". $
]

#example("指数型联合密度")[
  设 $(X,Y)$ 的密度为
  $ f(x,y) = cases(2 "e"^(-(2x+y)) & quad x>0 "且" y>0, 0 & quad "其他"). $
  (1) 求 $F(x,y)$；(2) 求 $P(Y<=X)$。

  #strong[解] (1) 当 $x>0,y>0$ 时，
  $ F(x,y)=integral_0^x integral_0^y 2 "e"^(-(2u+v)) dif v dif u = (1-"e"^(-2x))(1-"e"^(-y)); $
  其他情形按 $x<=0$ 或 $y<=0$ 取 0。
  (2)
  $ P(Y<=X)=integral.double_(y<=x) f(x,y) dif x dif y = integral_0^(+oo) integral_0^x 2 "e"^(-(2x+y)) dif y dif x = integral_0^(+oo) 2 "e"^(-2x)(1-"e"^(-x)) dif x = 1 - frac(2,3) = frac(1,3). $
  这里 $X ~ "Exp"(2)$，$Y ~ "Exp"(1)$，且 $f=f_X f_Y$，故 $X,Y$ 独立。
]

#example("三角形区域上的密度")[
  设 $(X,Y)$ 的密度为
  $ f(x,y) = cases(6 & quad x^2<=y<=x, 0 & quad "其他"). $
  (1) 求边缘密度 $f_X,f_Y$；(2) 判断 $X,Y$ 是否独立。

  #strong[解] 区域 $D={x^2<=y<=x}$ 满足 $0<=x<=1$。
  (1) 对固定的 $x in (0,1)$，$y$ 从 $x^2$ 到 $x$：
  $ f_X(x)=integral_(x^2)^x 6 dif y = 6(x-x^2), quad 0<x<1. $
  对固定的 $y in (0,1)$，$x$ 从 $y$ 到 $sqrt(y)$：
  $ f_Y(y)=integral_y^(sqrt(y)) 6 dif x = 6(sqrt(y)-y), quad 0<y<1. $
  (2) 因为 $f(x,y)=6 != f_X(x) f_Y(y)$（在区域内部），故 $X,Y$ 不独立。
  #strong[直观]：$Y$ 被限制在 $X^2$ 与 $X$ 之间，知道 $X$ 就大幅缩小 $Y$ 的范围，故不独立。
]

#example("单位圆上的均匀分布")[
  设 $(X,Y)$ 在单位圆 $D={x^2+y^2<=1}$ 上均匀分布。求边缘密度，并判断独立性。

  #strong[解] 圆面积 $pi$，故 $f(x,y)=1/pi$（$x^2+y^2<=1$）。
  对固定的 $x in (-1,1)$，$y$ 从 $-sqrt(1-x^2)$ 到 $sqrt(1-x^2)$：
  $ f_X(x)=integral_(-sqrt(1-x^2))^(sqrt(1-x^2)) frac(1,pi) dif y = frac(2 sqrt(1-x^2), pi). $
  同理 $f_Y(y)=frac(2 sqrt(1-y^2), pi)$。由于 $f(x,y) != f_X(x) f_Y(y)$，$X,Y$ 不独立。
  #strong[直观]：$X^2+Y^2<=1$ 的约束使“知道 $X$ 很大”会压缩 $Y$ 的范围。
]

#example("课堂练习：独立正态与均匀的联合密度")[
  设 $X ~ N(0,sigma^2)$，$Y ~ U(-a,a)$，且 $X,Y$ 独立，求联合密度。
  $ f(x,y)=f_X(x) f_Y(y)=frac(1,sqrt(2pi) sigma) "e"^(-x^2/(2 sigma^2)) dot frac(1,2a), quad x in RR, -a<y<a. $
  若进一步求 $P(|X-Y|<=5)$ 之类，只需在区域 $|x-y|<=5$ 上积分。
]

#insight("独立性 = 联合分布可因子分解")[
  $X,Y$ 独立 $<==>$ $F(x,y)=F_X(x)F_Y(y)$ $<==>$ $f(x,y)=f_X(x)f_Y(y)$（连续）或 $p_(i j)=p_(i dot)p_(dot j)$（离散）。
  #key[几何判据]：#hl[如果支撑域不是“矩形直积”]（三角形、圆盘、$x^2<=y<=x$），通常不独立；
  因为知道一个变量会限制另一个变量的范围。
  #strong[注意]：$g(X)$ 与 $h(Y)$ 独立不能反推 $X,Y$ 独立（除非 $g,h$ 是一一映射）。
]

== 独立性

#defn("随机变量的独立性")[
  设 $X,Y$ 的联合分布函数为 $F$，边缘分布函数为 $F_X,F_Y$。若对任意 $x,y$，
  $ F(x,y)=F_X(x) F_Y(y), $
  则称 $X$ 与 $Y$ #strong[相互独立]。
  等价地：对任意 Borel 集 $A,B$，$P(X in A, Y in B)=P(X in A)P(Y in B)$。
]

#thm("独立性的判别")[
  + 离散型：$p_(i j)=p_(i dot) p_(dot j)$ 对所有 $i,j$ 成立；
  + 连续型：$f(x,y)=f_X(x) f_Y(y)$ 几乎处处成立；
  + 一般情形：$F(x,y)=F_X(x) F_Y(y)$ 对所有 $x,y$ 成立。
]

#thm("独立性的继承")[
  若 $X,Y$ 独立，则对任意可测函数 $g,h$，$g(X)$ 与 $h(Y)$ 也独立。
  特别地，$X^2$ 与 $Y^2$ 独立，$e^X$ 与 $sin Y$ 独立。
  #strong[反之不成立]：$g(X)$ 与 $h(Y)$ 独立不能推出 $X,Y$ 独立（除非 $g,h$ 是一一映射）。
]

#note("独立性的直观检验")[
  若联合密度的支撑区域不是“矩形直积”形状（例如三角形、圆盘），通常不独立；
  若 $f(x,y)$ 能分解成 $g(x)h(y)$ 且支撑区域也是直积，则独立。
  但“能分解”要在整个平面上成立，不能只在某区域内部看。
]

#method("求 Z=g(X,Y) 的四把工具")[
  + #strong[分布函数法（万能）]：$F_Z(z)=P(g(X,Y)<=z)=integral.double_(g(x,y)<=z) f(x,y) dif x dif y$，再求导。
  + #strong[卷积（专用于和）]：#key[独立时] $f_(X+Y)(z)=integral f_X(x)f_Y(z-x) dif x$。
  + #strong[变换法（一一映射）]：引入辅助变量 $V$，求 $(Z,V)$ 的联合密度，再积掉 $V$。
  + #strong[极值公式]：$F_max=[F]^n$，$F_min=1-[1-F]^n$；联合极值用两支相加。
  #strong[选择顺序]：和 / 商优先卷积或公式；一般 $g$ 用分布函数法；一一映射用变换法；极值用极值公式。
]

== 二维随机向量函数的分布

=== 和的分布（卷积）

#thm("离散型：和的分布")[
  设 $(X,Y)$ 的联合分布律为 $p_(i j)$，$Z=X+Y$，则
  $ P(Z=z_k) = sum_((i,j): x_i+y_j=z_k) p_(i j). $
  若 $X,Y$ 独立，则
  $ P(Z=z_k) = sum_i P(X=x_i) P(Y=z_k-x_i) = sum_j P(X=z_k-y_j) P(Y=y_j). $
]

#thm("连续型：卷积公式")[
  设 $(X,Y)$ 的联合密度为 $f(x,y)$，$Z=X+Y$，则
  $ f_Z(z) = integral_(-oo)^(+oo) f(x,z-x) dif x = integral_(-oo)^(+oo) f(z-y,y) dif y. $
  若 $X,Y$ 独立，则
  $ f_Z(z) = integral_(-oo)^(+oo) f_X(x) f_Y(z-x) dif x = integral_(-oo)^(+oo) f_X(z-y) f_Y(y) dif y. $
]

#strong[证明（连续型）]：
$ F_Z(z)=P(X+Y<=z)=integral.double_(x+y<=z) f(x,y) dif x dif y = integral_(-oo)^(+oo) integral_(-oo)^(z-x) f(x,y) dif y dif x. $
对 $z$ 求导，得 $f_Z(z)=integral_(-oo)^(+oo) f(x,z-x) dif x$。

#example("泊松分布的可加性")[
  设 $X ~ P(lambda_1)$，$Y ~ P(lambda_2)$，且独立，则 $X+Y ~ P(lambda_1+lambda_2)$。

  #strong[解] 对 $k=0,1,dots$，
  $ P(X+Y=k)=sum_(i=0)^k P(X=i)P(Y=k-i)=sum_(i=0)^k frac(lambda_1^i, i!) "e"^(-lambda_1) frac(lambda_2^(k-i), (k-i)!) "e"^(-lambda_2) $
  $ = frac("e"^(-(lambda_1+lambda_2)), k!) sum_(i=0)^k C_k^i lambda_1^i lambda_2^(k-i) = frac((lambda_1+lambda_2)^k, k!) "e"^(-(lambda_1+lambda_2)). $
  公交车站例：第 $i$ 路车乘客数 $X_i ~ P(lambda_i)$，则总人数 $S_n=X_1+dots+X_n ~ P(lambda_1+dots+lambda_n)$。
]

#thm("二项、正态、Gamma 的可加性")[
  + 若 $X_i ~ B(n_i,p)$ 且相互独立，则 $sum_i X_i ~ B(sum_i n_i, p)$；
  + 若 $X_i ~ N(mu_i,sigma_i^2)$ 且相互独立，则 $sum_i X_i ~ N(sum_i mu_i, sum_i sigma_i^2)$；
  + 若 $X_i ~ Gamma(alpha_i,beta)$ 且相互独立（同一速率 $beta$），则 $sum_i X_i ~ Gamma(sum_i alpha_i, beta)$。
]

#example("指数分布之和：Erlang 分布")[
  设 $X,Y$ 独立且都服从 $"Exp"(lambda)$，求 $Z=X+Y$ 的密度。

  #strong[解] 由卷积公式，$z>0$ 时
  $ f_Z(z)=integral_0^z lambda "e"^(-lambda x) lambda "e"^(-lambda(z-x)) dif x = lambda^2 z "e"^(-lambda z). $
  即 $Z ~ Gamma(2,lambda)$。一般地，$n$ 个独立 $"Exp"(lambda)$ 之和服从 $Gamma(n,lambda)$，对应“第 $n$ 个事件到达的等待时间”。
]

#example("正态分布的可加性")[
  设 $X ~ N(mu_1,sigma_1^2)$，$Y ~ N(mu_2,sigma_2^2)$ 且独立，求 $Z=X+Y$ 的密度。

  #strong[解] 由卷积公式配方可得
  $ Z ~ N(mu_1+mu_2, sigma_1^2+sigma_2^2). $
  更一般地，独立正态变量的任意线性组合仍为正态：$sum_i a_i X_i ~ N(sum_i a_i mu_i, sum_i a_i^2 sigma_i^2)$。
  这是正态分布最重要的“稳定性”。
]

=== 商的分布

#thm("商的密度公式")[
  设 $(X,Y)$ 的联合密度为 $f(x,y)$，$Z=X/Y$，则
  $ f_Z(z) = integral_(-oo)^(+oo) |y| f(y z, y) dif y. $
]

#strong[证明思路]：$F_Z(z)=P(X/Y<=z)=integral.double_(x/y<=z) f(x,y) dif x dif y$，对 $z$ 求导；注意 $y>0$ 与 $y<0$ 时不等式方向不同，故出现 $|y|$。

#example("指数比")[
  设 $X,Y$ 独立且都服从 $"Exp"(1)$，求 $U=X/(X+Y)$ 的分布。
  #strong[解] 令 $U=X/(X+Y)$，$V=X+Y$，则 $X=U V$，$Y=(1-U)V$，$|J|=v$。
  $ f_(U,V)(u,v)="e"^(-v) v, quad 0<u<1, v>0. $
  对 $v$ 积分得 $f_U(u)=integral_0^(+oo) v "e"^(-v) dif v=1$，故 $U ~ U(0,1)$，且 $U$ 与 $V$ 独立。
  这是“两个独立指数变量归一化后均匀”的经典结论。
]

=== 极值的分布

#thm("最大值与最小值")[
  设 $X_1,dots,X_n$ 独立同分布，分布函数为 $F$，密度为 $f$。令
  $ X_((1)) = min_(1<=i<=n) X_i, quad X_((n)) = max_(1<=i<=n) X_i. $
  则
  $ F_(max)(z) = [F(z)]^n, quad f_(max)(z) = n [F(z)]^(n-1) f(z); $
  $ F_(min)(z) = 1-[1-F(z)]^n, quad f_(min)(z) = n [1-F(z)]^(n-1) f(z). $
]

#strong[推导]：${X_((n))<=z} = inter.big_(i=1)^n {X_i<=z}$，由独立性得 $[F(z)]^n$；
  ${X_((1))>z}=inter.big_(i=1)^n {X_i>z}$，故 $F_(min)(z)=1-[1-F(z)]^n$。

#example("最大值与最小值的联合密度")[
  设 $X,Y$ 独立同分布，密度为 $f$，分布函数为 $F$。令 $U=max(X,Y)$，$V=min(X,Y)$。求 $(U,V)$ 的联合密度。

  #strong[解] 当 $u>v$ 时，事件 ${U=u,V=v}$ 有两种实现：$(X,Y)=(u,v)$ 或 $(v,u)$。由微分法，
  $ g(u,v) = f(u,v)+f(v,u) = 2 f(u) f(v), quad u>v. $
  其他情形为 0。由此可求极差的分布。
]

#example("极差（作业）")[
  设 $X_1,dots,X_n$ 独立同分布，密度 $f$，分布 $F$，令 $R=X_((n))-X_((1))$。
  求 $R$ 的密度。提示：先求 $(X_((1)),X_((n)))$ 的联合密度，再令 $R=U-V$ 作变换。
  结果：
  $ f_R(r) = n(n-1) integral_(-oo)^(+oo) f(v) f(v+r) [F(v+r)-F(v)]^(n-2) dif v, quad r>0. $
]

#example("Rayleigh 分布")[
  设 $X,Y$ 独立且都服从 $N(0,1)$，求 $R=sqrt(X^2+Y^2)$ 的密度。

  #strong[解] 用极坐标 $x=r cos theta$，$y=r sin theta$，$r>0$，$theta in (0,2pi)$，雅可比 $|J|=r$。
  联合密度 $f(x,y)=frac(1,2pi) "e"^(-(x^2+y^2)/2)$，故
  $ f_(R,Theta)(r,theta) = frac(1,2pi) "e"^(-r^2/2) r. $
  对 $theta$ 积分得
  $ f_R(r) = r "e"^(-r^2/2), quad r>0. $
  称 $R$ 服从#strong[Rayleigh 分布]。它与 $Theta ~ U(0,2pi)$ 独立。
]

#method("变量变换四步")[
  + #strong[写变换]：$y_i=g_i(x_1,dots,x_k)$，确认是一一映射。
  + #strong[求逆]：解出 $x_i=g_i^(-1)(y_1,dots,y_k)$。
  + #strong[算雅可比]：$J=partial(x_1,dots,x_k)/partial(y_1,dots,y_k)$，取#key[绝对值]。
  + #strong[代公式]：$q(y)=f(g^(-1)(y)) abs(J)$，并写出 $y$ 的取值范围。
  #strong[检查]：$integral q(y) dif y=1$；线性变换时 $J$ 是常数。
]

== 多元随机向量的变换

#defn("一一变换的密度公式")[
  设 $X=(X_1,dots,X_k)$ 的密度为 $f(x_1,dots,x_k)$，变换
  $ Y_i = g_i(X_1,dots,X_k), quad i=1,dots,k $
  是一一对应，逆变换 $x=g^(-1)(y)$ 有连续偏导。记雅可比行列式
  其中 $J$ 是 $k times k$ 矩阵，其第 $(i,j)$ 元为 $frac(partial x_i, partial y_j)$。
  则 $Y$ 的密度为
  $ q(y_1,dots,y_k) = f(g^(-1)(y_1,dots,y_k)) abs(J), quad (y_1,dots,y_k) in "值域" D. $
]

#strong[证明（微分法）]：把“$Y=y$”翻译成“$X=g^{-1}(y)$”，
$ P(Y=y)=P(X=g^(-1)(y)) approx f(g^(-1)(y)) abs(dif x_1 dots dif x_k) = f(g^(-1)(y)) abs(J) dif y_1 dots dif y_k. $

#example("线性变换")[
  设 $(X,Y)$ 有联合密度 $f(x,y)$，$U=2X-Y$，$V=2X+3Y$，求 $(U,V)$ 的联合密度。

  #strong[解] 解出
  $ x=frac(3u+v,8), quad y=frac(v-u,4). $
  雅可比
  $ J = frac(partial(x,y), partial(u,v)) = det(mat(3/8, 1/8; -1/4, 1/4)) = frac(3,32)+frac(1,32)=frac(1,8). $
  故
  $ g(u,v) = frac(1,8) f(frac(3u+v,8), frac(v-u,4)). $
]

#example("最大值、最小值的联合分布")[
  设 $X,Y$ 独立同分布，密度 $f$。令 $U=max(X,Y)$，$V=min(X,Y)$。
  由 §3.5 的结果，$g(u,v)=2 f(u) f(v)$（$u>v$）。
  也可用变换法验证：逆变换有两支 $(x,y)=(u,v)$ 与 $(v,u)$，两支的#hl[雅可比绝对值均为 1]，故相加。
]

#example("和与比的联合变换")[
  设 $X,Y$ 独立同分布，均服从 $"Exp"(1)$。令 $U=X+Y$，$V=X/Y$，求 $(U,V)$ 的联合密度。

  #strong[解] 由 $u=x+y$，$v=x/y$ 解得
  $ x=frac(u v, 1+v), quad y=frac(u, 1+v), quad u>0, v>0. $
  雅可比
  $ J = det(mat(frac(v,1+v), frac(u,(1+v)^2); frac(1,1+v), -frac(u,(1+v)^2))) = -frac(u,(1+v)^2), quad abs(J)=frac(u,(1+v)^2). $
  故
  $ g(u,v) = "e"^(-u) frac(u,(1+v)^2), quad u>0, v>0. $
  由此 $U ~ Gamma(2,1)$，$V$ 的密度为 $1/(1+v)^2$（$v>0$），且 $U,V$ 独立。
]

#example("极坐标变换（Box–Muller 思想）")[
  设 $X,Y$ 独立且都服从 $N(0,1)$，令 $R=sqrt(X^2+Y^2)$，$Theta=arctan(Y/X)$。
  由 $x=r cos theta$，$y=r sin theta$，$|J|=r$，得
  $ g(r,theta)=frac(1,2pi) r "e"^(-r^2/2), quad r>0, 0<theta<2pi. $
  于是 $R$ 与 $Theta$ 独立，$Theta ~ U(0,2pi)$，$R$ 服从 Rayleigh 分布。
  #strong[注]：课件此处文字写作 $X,Y ~ U(0,1)$，但其给出的密度对应 $N(0,1)$；若真为 $U(0,1)$，结果不同。
]

== 多元正态分布

#defn("二元标准正态")[
  设 $X_1,X_2$ 独立且都服从 $N(0,1)$，则 $(X_1,X_2)$ 的联合密度为
  $ f(x_1,x_2)=frac(1,2pi) exp(-frac(x_1^2+x_2^2,2)). $
  称其服从#strong[二元标准正态分布] $N_2(0,I_2)$。
]

#thm("二元正态的构造")[
  设 $X=(X_1,X_2)'$ 为标准二元正态，$A$ 为 $2 times 2$ 满秩矩阵，$mu=(mu_1,mu_2)'$，令
  $ Y = A X + mu. $
  则 $Y$ 的联合密度为
  $ f_Y(y_1,y_2) = frac(1, 2pi sqrt(|Sigma|)) exp(-frac(1,2)(y-mu)' Sigma^(-1)(y-mu)), $
  其中
  $ Sigma = A' A = mat(sigma_1^2, rho sigma_1 sigma_2; rho sigma_1 sigma_2, sigma_2^2), quad |rho|<=1. $
  记 $Y ~ N_2(mu,Sigma)$。
]

#thm("二元正态的性质")[
  设 $(X_1,X_2) ~ N_2(mu,Sigma)$，则
  + 边缘分布：$X_1 ~ N(mu_1,sigma_1^2)$，$X_2 ~ N(mu_2,sigma_2^2)$；
  + $X_1,X_2$ 独立的充要条件是 $rho=0$；
  + 满秩线性变换仍为正态：$A X+b ~ N_2(A mu+b, A Sigma A')$；
  + 任意线性组合 $a_1 X_1+a_2 X_2+b$ 服从正态；
  + 若 $X_1,X_2$ 独立且都服从正态，则 $(X_1,X_2)$ 服从二元正态；反之不成立（见反例）。
]

#example("反例：边缘正态但联合不正态")[
  设
  $ f(x,y)=frac(1,2pi) exp(-frac(x^2+y^2,2)) (1+sin x sin y), quad x,y in RR. $
  它非负且积分为 1。其边缘密度为 $N(0,1)$：
  $ f_X(x)=frac(1,sqrt(2pi)) "e"^(-x^2/2), quad f_Y(y)=frac(1,sqrt(2pi)) "e"^(-y^2/2). $
  但 $f(x,y) != f_X(x) f_Y(y)$，故 $(X,Y)$ 不服从二元正态，且 $X,Y$ 不独立。
  #strong[教训]：边缘正态不能推出联合正态；“独立正态 $=>$ 联合正态”成立，但“联合正态”不是边缘正态的必然结果。
]

#thm("二元正态的条件分布")[
  设 $(X,Y) ~ N_2(mu,Sigma)$，其中
  $ mu=(mu_1,mu_2)', quad Sigma = mat(sigma_1^2, rho sigma_1 sigma_2; rho sigma_1 sigma_2, sigma_2^2). $
  则在给定 $Y=y$ 下，
  $ X mid Y=y ~ N(mu_(1|2), sigma_(1|2)^2), $
  其中
  $ mu_(1|2) = mu_1 + rho frac(sigma_1,sigma_2)(y-mu_2), quad sigma_(1|2)^2 = sigma_1^2(1-rho^2). $
]

#strong[证明思路]：$f_(X|Y)(x|y) prop f(x,y)$，把联合密度中关于 $x$ 的二次型配方，
  即得均值为 $mu_1+rho sigma_1(y-mu_2)/sigma_2$、方差为 $sigma_1^2(1-rho^2)$ 的正态密度。

#note("多元正态")[
  $k$ 元正态的密度为
  $ f(x)=frac(1,(2pi)^(k/2) sqrt(|Sigma|)) exp(-frac(1,2)(x-mu)' Sigma^(-1)(x-mu)), $
  其中 $Sigma$ 为 $k times k$ 正定协方差矩阵。多元正态由均值向量与协方差矩阵完全确定；
  其任意线性变换、任意边缘、任意条件分布仍为正态。这是它在统计中地位核心的原因。
]

#insight("条件分布 = 在切片上重新归一化")[
  连续型给定 $Y=y$ 后，$X$ 的分布是联合密度在直线 $Y=y$ 上的#key[切片]，再除以边缘密度 $f_Y(y)$。
  所以条件密度一定非负、积分为 1；条件期望 $op("E")(X mid Y=y)$ 就是这条切片上的平均值。
  二元正态的条件分布仍是正态，均值随 $y$ 线性移动，方差变小（$sigma_1^2(1-rho^2)$）——这是“知道 $Y$ 后 $X$ 的不确定性下降”。
]

== 条件分布

#defn("离散型条件分布律")[
  设 $(X,Y)$ 为二维离散型，$p_(dot j)=P(Y=y_j)>0$。称
  $ p_(i|j) = P(X=x_i mid Y=y_j) = frac(p_(i j), p_(dot j)), quad i=1,2,dots $
  为在 $Y=y_j$ 条件下 $X$ 的#strong[条件分布律]。
  类似定义 $p_(j|i)=p_(i j)/p_(i dot)$。
]

#thm("条件分布律的性质")[
  固定 $j$，$p_(i|j)>=0$，$sum_i p_(i|j)=1$；条件分布仍是概率分布，具有普通概率的一切性质。
]

#defn("连续型条件密度")[
  设 $(X,Y)$ 的联合密度为 $f(x,y)$，边缘密度 $f_Y(y)>0$。称
  $ f_(X|Y)(x|y) = frac(f(x,y), f_Y(y)) $
  为在 $Y=y$ 条件下 $X$ 的#strong[条件密度]：#key[#hl[联合密度除以边缘密度]]。它满足非负性与规范性：
  $ f_(X|Y)(x|y)>=0, quad integral_(-oo)^(+oo) f_(X|Y)(x|y) dif x = 1. $
  条件分布函数：
  $ F_(X|Y)(x|y) = P(X<=x mid Y=y) = integral_(-oo)^x f_(X|Y)(u|y) dif u. $
]

#thm("连续场合的全概率与贝叶斯公式")[
  $ f_Y(y) = integral_(-oo)^(+oo) f_X(x) f_(Y|X)(y|x) dif x, $
  $ f_(X|Y)(x|y) = frac(f_X(x) f_(Y|X)(y|x), integral_(-oo)^(+oo) f_X(u) f_(Y|X)(y|u) dif u). $
]

#example("泊松条件下二项")[
  设 $X ~ P(lambda_1)$，$Y ~ P(lambda_2)$ 且独立。求在 $X+Y=n$ 条件下 $X$ 的条件分布。

  #strong[解] 由泊松可加性 $X+Y ~ P(lambda_1+lambda_2)$。对 $0<=k<=n$，
  $ P(X=k mid X+Y=n) = frac(P(X=k)P(Y=n-k), P(X+Y=n)) = frac(frac(lambda_1^k,k!)"e"^(-lambda_1) frac(lambda_2^(n-k),(n-k)!)"e"^(-lambda_2), frac((lambda_1+lambda_2)^n,n!)"e"^(-(lambda_1+lambda_2))) $
  $ = C_n^k paren(frac(lambda_1,lambda_1+lambda_2))^k paren(frac(lambda_2,lambda_1+lambda_2))^(n-k). $
  即 $X mid X+Y=n ~ B(n, lambda_1/(lambda_1+lambda_2))$。
]

#example("商店顾客")[
  设某段时间进入商店的人数 $N ~ P(lambda)$，每位顾客购物的概率为 $p$，且各顾客是否购物相互独立。
  求最终购物人数 $K$ 的分布。

  #strong[解] 由泊松分裂，$K ~ P(lambda p)$。也可由全概率公式：
  $ P(K=k)=sum_(n=k)^oo P(N=n) C_n^k p^k (1-p)^(n-k) = frac((lambda p)^k,k!) "e"^(-lambda p). $
  购物者与非购物者人数相互独立，分别为 $P(lambda p)$ 与 $P(lambda(1-p))$。
]

#example("单位圆的条件密度")[
  设 $(X,Y)$ 在单位圆上均匀分布，$f(x,y)=1/pi$（$x^2+y^2<=1$）。求给定 $Y=y$ 时 $X$ 的条件密度。

  #strong[解] 对 $|y|<=1$，$f_Y(y)=frac(2 sqrt(1-y^2),pi)$。故
  $ f_(X|Y)(x|y) = frac(1/pi, 2 sqrt(1-y^2)/pi) = frac(1, 2 sqrt(1-y^2)), quad |x|<=sqrt(1-y^2). $
  即在给定 $Y=y$ 后，$X$ 在弦 $[-sqrt(1-y^2), sqrt(1-y^2)]$ 上均匀分布。
  #strong[注意]：虽然边缘都是“中间大、两边小”，条件分布却是均匀的——边缘与条件不是一回事。
]

#example("正态条件")[
  设 $X ~ N(mu,sigma_1^2)$，在给定 $X=x$ 下 $Y ~ N(x,sigma_2^2)$。求 $Y$ 的边缘分布。

  #strong[解] 由连续全概率公式，
  $ f_Y(y)=integral_(-oo)^(+oo) f_X(x) f_(Y|X)(y|x) dif x. $
  两个正态密度的卷积仍是正态，均值为 $mu$，方差为 $sigma_1^2+sigma_2^2$，故
  $ Y ~ N(mu, sigma_1^2+sigma_2^2). $
  直观：$Y=X+epsilon$，其中 $X ~ N(mu,sigma_1^2)$，$epsilon ~ N(0,sigma_2^2)$ 独立，故方差相加。
]

#method("协方差与相关系数：三步算")[
  + #strong[算三个期望]：$op("E")X$、$op("E")Y$、$op("E")(X Y)$（用联合密度 / 联合分布律，或 LOTUS）。
  + #strong[套公式]：$op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y$；$rho=op("Cov")(X,Y)/(sigma_X sigma_Y)$。
  + #strong[判关系]：独立 $=>$ $op("Cov")=0$；反之不成立（除二元正态）。$|rho|=1$ $<==>$ 几乎必然线性关系。
  #strong[简化技巧]：对称区域（圆盘、正方形）常由对称性直接得 $op("Cov")=0$；线性组合用双线性展开。
]

== 多元随机向量的数字特征

#defn("二元函数的期望")[
  设 $H(X,Y)$ 为可测函数。
  + 离散型：$op("E") H(X,Y) = sum_i sum_j H(x_i,y_j) p_(i j)$；
  + 连续型：$op("E") H(X,Y) = integral.double f(x,y) H(x,y) dif x dif y$。
  特别地，$op("E")(X)=sum_i x_i p_(i dot)$ 或 $integral x f_X(x) dif x$。
]

#example("E|X−Y| 的计算")[
  设 $X,Y$ 独立且都服从 $U(0,a)$，求 $E|X-Y|$。

  #strong[解] 联合密度 $f(x,y)=1/a^2$（$0<x,y<a$）。
  $ E|X-Y| = integral_0^a integral_0^a |x-y| frac(1,a^2) dif x dif y = frac(1,a^2) dot 2 integral_0^a integral_0^x (x-y) dif y dif x = frac(2,a^2) integral_0^a frac(x^2,2) dif x = frac(a,3). $
]

#thm("期望与方差的性质（多元）")[
  + $op("E")(X+Y)=op("E")(X)+op("E")(Y)$，推广 $op("E")(sum_i X_i)=sum_i op("E")(X_i)$；
  + 单调性：$X<=Y => op("E")(X)<=op("E")(Y)$；
  + $|op("E")(X)|<=op("E")|X|$；
  + 若 $X,Y$ 独立，则 $op("E")(X Y)=op("E")(X) op("E")(Y)$，推广到有限个独立变量之积；
  + 若 $X,Y$ 独立，则 $op("Var")(X+Y)=op("Var")(X)+op("Var")(Y)$。
]

#example("超几何分布的期望")[
  设 $X ~ H(N,M,n)$。令 $X_i$ 表示第 $i$ 次抽到次品（取 1）或正品（取 0），则 $X=sum_(i=1)^n X_i$。
  无论放回与否，$op("E")(X_i)=M/N$，故
  $ op("E")(X)=sum_(i=1)^n op("E")(X_i) = frac(n M, N). $
  #strong[关键]：线性性不需要独立性；超几何的 $X_i$ 并不独立，但期望仍可加。
]

#defn("协方差")[
  设 $X,Y$ 的期望、方差存在，称
  $ op("Cov")(X,Y) = op("E")[(X-op("E")X)(Y-op("E")Y)] $
  为 $X,Y$ 的#strong[协方差]。
  计算公式：
  $ op("Cov")(X,Y) = op("E")(X Y) - op("E")(X) op("E")(Y). $
]

#thm("协方差的性质")[
  + $op("Cov")(X,Y)=op("Cov")(Y,X)$；
  + $op("Cov")(X,X)=op("Var")(X)$；
  + $op("Cov")(a X,b Y)=a b op("Cov")(X,Y)$；
  + $op("Cov")(a X+b Y,Z)=a op("Cov")(X,Z)+b op("Cov")(Y,Z)$（双线性）；
  + 若 $X,Y$ 独立，则 $op("Cov")(X,Y)=0$；反之不成立。
]

#defn("相关系数")[
  设 $op("Var")(X)>0$，$op("Var")(Y)>0$，称
  $ rho_(X Y) = op("Corr")(X,Y) = frac(op("Cov")(X,Y), sqrt(op("Var")(X)) sqrt(op("Var")(Y))) $
  为 $X,Y$ 的#strong[相关系数]。
]

#thm("Schwarz 不等式与相关系数的性质")[
  + $|op("E")(X Y)| <= sqrt(op("E")(X^2) op("E")(Y^2))$；
  + $|rho_(X Y)|<=1$；
  + $|rho_(X Y)|=1$ 的充要条件是存在常数 $a,b$，使 $P(Y=a+b X)=1$；
  + 若 $X,Y$ 独立，则 $rho_(X Y)=0$；反之不成立。
]

#strong[证明要点]：对任意 $a,b$，$op("E")(a X+b Y)^2>=0$ 导出二次型半正定，判别式非正，即得 Schwarz；
  等号成立当且仅当存在不全为零的 $a,b$ 使 $P(a X+b Y=0)=1$。

#example("不相关但不独立")[
  设 $X ~ N(0,1)$，$Y=X^2$。求 $op("Cov")(X,Y)$。

  #strong[解] $op("E")(X)=0$，$op("E")(X Y)=op("E")(X^3)=0$（奇函数对称），故
  $ op("Cov")(X,Y)=0-0 dot op("E")(Y)=0. $
  但 $Y$ 完全由 $X$ 决定，二者显然不独立。
  #strong[教训]：相关系数只度量#strong[线性]关联；$rho=0$ 只说明“没有线性关系”，不说明“没有关系”。
]

#example("协方差计算")[
  设 $(X,Y)$ 的密度为 $f(x,y)=3x$（$0<y<x<1$）。求 $op("Cov")(X,Y)$。

  #strong[解]
  $ op("E")(X)=integral_0^1 integral_0^x x dot 3x dif y dif x = integral_0^1 3x^3 dif x = frac(3,4), $
  $ op("E")(Y)=integral_0^1 integral_0^x y dot 3x dif y dif x = integral_0^1 frac(3x^3,2) dif x = frac(3,8), $
  $ op("E")(X Y)=integral_0^1 integral_0^x x y dot 3x dif y dif x = integral_0^1 frac(3x^4,2) dif x = frac(3,10). $
  故
  $ op("Cov")(X,Y) = frac(3,10)-frac(3,4)dot frac(3,8) = frac(3,160). $
]

#defn("协方差矩阵")[
  设随机向量 $X=(X_1,dots,X_k)'$ 的各分量方差存在，称
  $ Sigma = (op("Cov")(X_i,X_j))_(k times k) $
  为 $X$ 的#strong[协方差矩阵]。其对角元为各分量方差，非对角元为协方差。
]

#thm("协方差矩阵的性质")[
  + $Sigma$ 对称且半正定：对任意向量 $a$，$a' Sigma a=op("Var")(a'X)>=0$；
  + 若 $Y=A X+b$，则 $Sigma_Y=A Sigma_X A'$；
  + $X,Y$ 不相关 $<==>$ $op("Cov")(X,Y)=0$ $<==>$ $Sigma$ 的非对角元为 0（二元情形）；
  + 对二元正态，$X,Y$ 独立 $<==>$ $rho=0$ $<==>$ $Sigma$ 为对角阵。这一等价#key[#hl[只对正态分布成立]]。
]

#example("多项分布的协方差矩阵")[
  设 $(X_1,dots,X_k) ~ "Mult"(n;p_1,dots,p_k)$，即 $n$ 次独立试验中第 $i$ 类结果出现 $X_i$ 次，
  $sum_i p_i=1$，$sum_i X_i=n$。则
  $ op("E")(X_i)=n p_i, quad op("Var")(X_i)=n p_i(1-p_i), quad op("Cov")(X_i,X_j)=-n p_i p_j quad (i!=j). $
  协方差矩阵为 $Sigma=n("diag"(p)-p p')$，其中 $p=(p_1,dots,p_k)'$。
  #strong[解释]：$X_i$ 与 $X_j$ 负相关——某一类多了，其他类必然少了（总和固定）。
]

#note("相关系数的符号")[
  $rho>0$ 称为#strong[正相关]（一个变量增大时另一个倾向于增大）；$rho<0$ 为#strong[负相关]；
  $rho=0$ 为#strong[不相关]（#key[#hl[只表示没有线性关系]]）。
  $|rho|$ 越接近 1，线性关系越强；$|rho|=1$ 时几乎必然落在一条直线上。
]

#example("投资组合（Markowitz）")[
  两支股票：Cinematics 年回报率 $X$，期望 10%，标准差 8%；RTV 年回报率 $Y$，期望 10%，标准差 4%；
  相关系数 $rho=-0.75$。设投资组合 $Z=a X+(1-a)Y$。
  (1) 求 $E Z$；(2) 求 $op("Var")(Z)$；(3) 求最优 $a$。

  #strong[解] (1) $E Z=0.1a+0.1(1-a)=0.1$，与 $a$ 无关。
  (2)
  $ op("Var")(Z)=a^2(0.08)^2+(1-a)^2(0.04)^2+2a(1-a)(0.08)(0.04)(-0.75) $
  $ = 10^(-4)(128a^2-80a+16). $
  (3) 对 $a$ 求导：$256a-80=0$，$a=0.3125$。此时
  $ op("Var")(Z)=10^(-4)(128 times 0.097656-25+16) approx 3.5 times 10^(-4), quad sigma_Z approx 0.0187. $
  即约 31% 投 Cinematics、69% 投 RTV，可在保持期望 10% 的同时把标准差从 8% 降到约 1.9%。
  这就是#strong[分散化]：负相关资产组合能显著降低风险。
]

== 条件期望与信息量（补充）

#defn("条件期望")[
  给定 $Y=y$，$X$ 的条件期望定义为
  $ op("E")(X mid Y=y) = cases(sum_i x_i P(X=x_i mid Y=y) & quad "离散型", integral_(-oo)^(+oo) x f_(X|Y)(x|y) dif x & quad "连续型"). $
  记 $h(y)=op("E")(X mid Y=y)$，则 $op("E")(X mid Y)=h(Y)$ 是 $Y$ 的函数，本身也是随机变量。
]

#thm("全期望公式（重期望公式）")[
  $ op("E")(X) = op("E")[op("E")(X mid Y)]. $
]

#strong[证明（连续型）]：
$ op("E")[op("E")(X mid Y)] = integral_(-oo)^(+oo) paren(integral_(-oo)^(+oo) x f_(X|Y)(x|y) dif x) f_Y(y) dif y = integral.double x f(x,y) dif x dif y = op("E")(X). $

#defn("熵")[
  设离散随机变量 $X$ 的分布律为 $p(x)$，称
  $ op("H")(X) = -op("E") log p(X) = -sum_x p(x) log p(x) $
  为 $X$ 的#strong[熵]（信息熵）。它度量分布的不确定性；$log$ 的底决定单位（底 2 为比特，底 $"e"$ 为奈特）。
]

#note("Shannon 的三条公理")[
  Shannon（1948）指出，若不确定性度量 $H$ 满足：
  + 是概率分布的连续函数；
  + 等可能结果的个数越多，$H$ 越大；
  + 把一个试验分成两个阶段，未分割前的 $H$ 应等于分割后的 $H$ 的加权和（可分解性），
  则满足这三条的唯一度量（相差一个常数倍）就是
  $ H(X) = -sum_x p(x) log p(x). $
  这就是熵的公理化刻画。
]

#example("熵的计算")[
  + 伯努利 $B(1,p)$：$H=-p log p-(1-p)log(1-p)$，在 $p=1/2$ 时最大为 $log 2$；
  + 均匀分布 $U{1,dots,m}$：$H=log m$；
  + 指数分布 $"Exp"(lambda)$：$H=1-ln lambda$；
  + 正态分布 $N(mu,sigma^2)$：$H=frac(1,2) ln(2pi "e" sigma^2)$。
  + 课件“甲乙射手”：甲命中 / 不中概率各 $0.5$，$H=1$ bit；乙为 $0.9/0.1$，$H approx 0.469$ bit。
    甲的分布更不确定，熵更大。
]

#thm("条件熵与 Jensen 不等式")[
  + 条件熵：$op("H")(X mid Y)=-op("E") log p(X mid Y)$；
  + $op("H")(X mid Y)<=op("H")(X)$（条件减少不确定性）；
  + Jensen 不等式：对凸函数 $phi$，$op("E") phi(X)>=phi(op("E") X)$；对凹函数反向。
]

#defn("KL 散度与互信息")[
  $ D_"KL"(P || Q) = op("E")_P log frac(p(X),q(X)) >= 0, $
  等号当且仅当 $p=q$。它度量两个分布的差异（不对称）。
  互信息：
  $ I(X,Y)=D_"KL"[p(x,y) || p_X(x) p_Y(y)], $
  度量 $X,Y$ 的相依程度；$I(X,Y)=0$ 当且仅当 $X,Y$ 独立。
]

#note("信息量与概率论的联系")[
  熵、KL 散度、互信息是机器学习与统计推断的基础工具：
  + 最大熵原理：在已知约束下选熵最大的分布；
  + 交叉熵损失：$H(P,Q)=-sum p log q$，最小化它等价于最小化 $D_"KL"(P||Q)$；
  + 互信息可用于特征选择、独立性检验。
]

#extend("本章到后续")[
  + #strong[联合分布 → Copula]：边缘分布 + 相依结构（Copula）才能确定联合分布；本章的“边缘不能反推联合”在金融相关性建模中就是 Copula 的作用。
  + #strong[条件分布 → 回归]：$op("E")(Y mid X=x)$ 就是回归函数；线性回归、机器学习中的条件均值都在这里。
  + #strong[协方差 → PCA / 因子模型]：协方差矩阵的特征值分解是主成分分析的核心。
  + #strong[熵 / 互信息 → 机器学习]：交叉熵损失、互信息特征选择、变分推断都建立在本章补充内容上。
]

== 本章方法总结

#strong[二维分布题的标准流程]：

#table(
  columns: (auto, 1.1fr, 1.6fr),
  align: (left, left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([已知], [求], [方法]),
  [联合分布律], [边缘 / 条件 / 独立], [行和、列和、$p_(i j)/p_(dot j)$、$p_(i j)=p_(i dot)p_(dot j)$],
  [联合密度], [边缘 / 条件 / 独立], [对另一变量积分、$f/f_Y$、$f=f_X f_Y$],
  [边缘 + 条件], [联合], [$f(x,y)=f_Y(y) f_(X|Y)(x|y)$],
  [联合], [$Z=g(X,Y)$], [分布函数法 / 变换法 / 卷积 / 极值公式],
  [联合], [协方差 / 相关系数], [$E(X Y)-E X E Y$，$rho=op("Cov")(X,Y)/sqrt(op("Var")(X) op("Var")(Y))$],
)

#block(inset: 0em)[
  #set text(size: 9pt)
  #strong[易错点]：
  + 由边缘分布臆造联合分布（必须给出相依结构）；
  + 求边缘密度时积分限写错（先画支撑区域）；
  + 判断独立性时忽略支撑区域是否直积；
  + 卷积忘雅可比、条件密度方向写反、极值 $[F]^n$ 与 $1-(1-F)^n$ 弄混、 雅可比方向 / 绝对值取错。
]
