#import "template.typ": *

#set document(title: "工科概率论与数理统计（A）习题精讲与自测答案", author: "wolllf (https://github.com/Ariestar)")

#set page(
  paper: "a4",
  margin: (x: 1.85cm, y: 2.0cm),
  numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(columns: (1fr, auto), align: (left, right),
      [工科概率论与数理统计（A）· 习题精讲与自测答案],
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
#set par(justify: true, leading: 0.72em, spacing: 0.9em, first-line-indent: (amount: 2em, all: false))
#set heading(numbering: (..n) => {
  let p = n.pos()
  if p.len() == 1 { none } else { numbering("1.1", ..p) }
})
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.6em, below: 0.9em)[
    #line(length: 100%, stroke: 1.2pt + rgb("#1F3864"))
    #v(0.3em)
    #text(size: 19pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))[#it.body]
  ]
}
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))
#show outline.entry.where(level: 1): set text(weight: "bold", fill: rgb("#1F3864"))

#page(header: none, footer: none)[
  #v(2cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 工科概率论与数理统计（A）]
    #v(1em)
    #line(length: 68%, stroke: 1.5pt + navy)
    #v(1em)
    #text(size: 27pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[习题精讲与自测答案]
    #v(0.6em)
    #text(size: 13pt, fill: blue)[分章闭卷自测 35 题 · 第九 / 十周作业题精讲]
    #v(1em)
    #line(length: 68%, stroke: 1.5pt + navy)
  ]
  #v(2.6cm)
  #align(center)[
    #block(width: 82%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1.1em, radius: 4pt)[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        使用顺序：读完主笔记每章 → 闭卷做章末 5 题自测 → 对照本册答案 → 错题回到主笔记对应方法框；
        作业题先按索引定位考点，再遮住解答重做。本册与主笔记、三套模拟卷配套使用。
      ]
    ]
  ]
  #v(4.4cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf · GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

#pagebreak()
#outline(title: [目 录], depth: 1, indent: auto)

= 使用说明

#table(
  columns: (1fr, 1.9fr, 1.8fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([部分], [内容], [怎么用]),
  [一、分章自测答案], [七章共 35 题（每章 5 题）的答案与关键提示], [先闭卷作答，再核对；错题回主笔记方法框],
  [二、作业题精讲], [第九、十周作业 19 个题号索引 + 7 道代表题完整解答], [先看索引定位题型，再遮住解答重做],
)

#note("自测的正确用法")[
  自测不是“看懂答案”，而是#hl[合上笔记能否复述步骤]。每题控制在 3 分钟内；卡住时先回到该章“本章导航”与方法框，写出识别信号与公式，再看提示。答案只给关键步骤与结论，详细推导在主笔记对应例题。
]

= 分章自测答案与提示

== 第一章 随机事件与概率

+ 互斥指 $A B = emptyset$；独立指 $P(A B)=P(A)P(B)$。正概率下互斥推出 $P(A B)=0 != P(A)P(B)$，故#hl[互斥不独立]。
+ 利用对立事件：
  $ P = 1 - frac(12 dot 11 dot 10 dot 9 dot 8, 12^5) = 1 - frac(95040,248832) approx 0.6181. $
+ 由原因推结果用#hl[全概率]：先找完备事件组 $A_i$，$P(B)=sum P(A_i)P(B mid A_i)$；已知结果反推原因用#hl[贝叶斯]：先验 × 似然再归一化。
+ 正方形中 $|x-y|<1/2$ 的补集是两个直角边为 $1/2$ 的三角形，故
  $ P = 1 - 2 dot frac(1,2)(1/2)^2 = 1 - frac(1,4) = frac(3,4). $
+ 需要满足两两独立与三阶乘积：
  $ P(A B)=P(A)P(B), P(A C)=P(A)P(C), P(B C)=P(B)P(C), P(A B C)=P(A)P(B)P(C). $
  只验证前三个不够。

== 第二章 随机变量及其分布

+ $F(x)$ 单调不减、右连续、$F(-oo)=0$，$F(+oo)=1$。
+ 由无记忆性：
  $ P(X>s+t mid X>s) = frac(P(X>s+t),P(X>s)) = frac("e"^(-lambda(s+t)),"e"^(-lambda s)) = "e"^(-lambda t) = P(X>t). $
+ $P(Y<=y)=P(|X|<=sqrt(y))=2Phi(sqrt(y))-1$（$y>0$），求导得
  $ f_Y(y) = frac(1,sqrt(2pi y)) "e"^(-y\/2), quad y>0 $（即 $chi^2(1)$ 密度）。
+ $X~U(-1,1)$，密度 $1\/2$：
  $ op("E")|X| = integral_(-1)^1 |x| frac(1,2) dif x = integral_0^1 x dif x = frac(1,2), quad op("Var")X = frac((1-(-1))^2,12) = frac(1,3). $
+ 离散：$op("E")g(X)=sum g(x_k)p_k$；连续：$integral g(x)f(x) dif x$；混合：分段相加。统一写法是 $op("E")g(X)=integral g(x) dif F(x)$（LOTUS）。

== 第三章 多维随机向量

+ 不能。边缘分布 + 相依结构（Copula / 条件分布）才能确定联合分布；只有在独立时联合才等于边缘乘积。
+ 区域 $0<x<1,0<y<1,x+y<=1$ 是直角三角形，面积 $1\/2$，故 $P(X+Y<=1)=1\/2$。和的密度为
  $ f_Z(z)=cases(z & quad 0<z<1, 2-z & quad 1<=z<2, 0 & quad "其他"). $
+ 独立 $=>$ 不相关（$op("Cov")=0$）；反之一般不成立。二元正态下 $rho=0$ 与独立等价。
+ 离散：$P(Z=z_k)=sum_i P(X=x_i,Y=z_k-x_i)=sum_i p_X(x_i)p_Y(z_k-x_i)$；
  连续：$f_Z(z)=integral f_X(x)f_Y(z-x) dif x$（独立时）。
+ $X mid Y=y ~ N(mu_1 + rho frac(sigma_1,sigma_2)(y-mu_2), sigma_1^2(1-rho^2))$。

== 第四章 大数定律与中心极限定理

+ 几乎处处 $=>$ 依概率 $=>$ 依分布；反之不成立（依分布 + 极限为常数 $<=>$ 依概率）。
+ 条件：$X_i$ iid，$op("E")X=mu$，$op("Var")X=sigma^2<oo$；结论：$overline(X)_n ->^p mu$。
  证明核心：
  $ op("Var")(overline(X)_n)=frac(sigma^2,n), quad P(|overline(X)_n-mu|>=epsilon) <= frac(sigma^2,n epsilon^2) -> 0. $
+ 设 $Z=(S_n-n p)\/sqrt(n p q)$，加连续性修正：
  $ P(S_n<=k) = P(S_n<=k+0.5) approx Phi(frac(k+0.5-n p,sqrt(n p q))). $
+ $op("Var")overline(X)=9\/100$，标准差 $3\/10=0.3$，故 $0.6\/0.3=2$，
  $ P(|overline(X)-mu|<0.6) approx P(|Z|<2) = 2Phi(2)-1 approx 0.9545. $
+ 大数定律回答“$overline(X)$ 稳定到 $mu$”（位置）；中心极限定理回答“$sqrt(n)(overline(X)-mu)$ 的分布”（波动形状与 $1\/sqrt(n)$ 量级）。

== 第五章 统计量及抽样分布

+ 统计量是样本的函数且不含未知参数。$overline(X)$ 与 $S^2$ 是统计量；当 $mu$ 未知时 $overline(X)-mu$ 含未知参数，不是统计量。
+ $sum_(i=1)^n X_i^2 ~ chi^2(n)$；$op("E")=n$，$op("Var")=2n$。
+ 若总体正态，则 $T=frac(overline(X)-mu,S\/sqrt(n)) ~ t(n-1)$；前提是 $overline(X)$ 与 $S^2$ 独立、$S^2$ 分母为 $n-1$。
+ 方差比的枢轴量：
  $ frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2) = frac(S_1^2,S_2^2) dot frac(sigma_2^2,sigma_1^2) ~ F(n_1-1,n_2-1). $
+ 为保证无偏：
  $ op("E")S^2 = frac(1,n-1) op("E")[sum(X_i-overline(X))^2] = sigma^2; $
  若分母用 $n$，期望为 $frac(n-1,n)sigma^2$，有偏。

== 第六章 参数估计

+ 无偏：$op("E")_theta hat(theta)=theta$ 对所有 $theta$；相合：$hat(theta)->^p theta$。
  无偏不一定相合（如 $X_1$ 估计 $mu$）；相合不一定无偏（如 $hat(lambda)=1\/overline(X)$ 的 MLE）；有偏估计也可能 MSE 更小。
+ $U(0,theta)$：矩估计 $hat(theta)_M=2overline(X)$，MLE $hat(theta)_("MLE")=X_((n))$；MSE 分别为
  $ frac(theta^2,3n), quad frac(2theta^2,(n+1)(n+2)); $
  $n=2$ 相等，$n>=3$ 时 MLE 的 MSE 更小。
+ $I(p)=frac(1,p(1-p))$；C-R 下界 $frac(p(1-p),n)$；$op("Var")overline(X)=p(1-p)\/n$，达到下界，故 $overline(X)$ 有效（也是 UMVUE）。
+ $sigma$ 未知用 $t(n-1)$：
  $ overline(X) +- t_(alpha\/2)(n-1) frac(S,sqrt(n)), quad alpha=0.05 "时" t_(0.025)(n-1). $
+ 重复抽样时约有 $1-alpha$ 的区间覆盖 $theta$。$theta$ 固定、区间随机；对已算出的固定区间不能说 $P(theta in [a,b])=1-alpha$，也不能说 $theta$ 有 95% 概率落在其中。

== 第七章 假设检验

+ 第一类错误（弃真）：$H_0$ 真却拒绝，概率 $alpha=P_theta(X in W)$（$theta in Theta_0$）；第二类错误（存伪）：$H_1$ 真却不拒绝，概率 $beta=P_theta(X in W^c)$（$theta in Theta_1$）；功效 $g_W(theta)=P_theta(X in W)=1-beta(theta)$（$theta in Theta_1$）。
+ $p$ 值：$H_0$ 下检验统计量取到比观测值更极端值的概率。$p<=alpha$ 拒绝 $H_0$；$p>alpha$ 不拒绝。$p$ 值不是 $P(H_0 mid "数据")$。
+ $sigma$ 已知：$Z=frac(overline(X)-mu_0,sigma_0\/sqrt(n))~N(0,1)$；$sigma$ 未知（总体正态）：$T=frac(overline(X)-mu_0,S\/sqrt(n))~t(n-1)$。
+ 成对数据：先作差 $Z_i=X_i-Y_i$，做单样本 $t$ 检验，$T_Z=frac(overline(Z),S_Z\/sqrt(n))~t(n-1)$；独立两样本等方差：$T_w~t(n+m-2)$。成对自由度是 $n-1$，不是 $2n-2$。
+ 拒绝 $H_0$：有显著统计证据支持 $H_1$；不拒绝 $H_0$：证据不足，不能写“接受 / 证明 $H_0$ 为真”；$H_1$ 是否被支持由是否拒绝 $H_0$ 决定。


= 作业题精讲

== 作业题精选（第九、十周）

作业题的价值在于“把方法用一遍”。下面先给出题号索引，再挑 6 道最能代表题型的题写完整解答；其余题可按索引回到对应小节对照。

#table(
  columns: (0.65fr, 0.9fr, 1.2fr, 2.2fr),
  align: (left, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([周次], [题号], [考点], [关键结果 / 方法]),
  [第九周], [2.1-5], [指数分布矩、偏度峰度], [$mu_k=k!/lambda^k$，偏度 2，峰度 9],
  [第九周], [2.1-8], [$chi^2(2)$ 分布函数与分位数], [$F=1-"e"^(-x/2)$，$x_p=-2ln(1-p)$],
  [第九周], [2.1-11], [正态分位数], [$x=mu+sigma z_(0.05)$],
  [第九周], [3.1-2], [计数 / 联合分布], [按约束数解，注意等可能],
  [第九周], [3.2-2], [联合 CDF 求边缘], [$F_X(x)=F(x,+oo)$],
  [第九周], [3.2-5], [联合密度求边缘、判独立], [固定变量积分；$f=f_X f_Y$],
  [第九周], [3.3-6], [卷积：$U(0,1)+"Exp"(1)$], [分段卷积，注意 $z<1$ 与 $z>=1$],
  [第九周], [3.3-10], [卷积：均匀 + 均匀 / 指数], [三角形分布；分段],
  [第九周], [3.3-15], [极坐标变换], [$f_(R,Theta)=r/pi$，$R,Theta$ 独立],
  [第十周], [3.4-1], [离散 max / min 分布], [列表合并相同取值],
  [第十周], [3.4-3], [$P(X Y=0)=1$ 的联合表], [先确定零概率格，再归一化],
  [第十周], [3.4-4], [次序统计量], [顺序统计量的分布 / 期望],
  [第十周], [3.4-5], [ coupon collector ], [$E X=n H_n$],
  [第十周], [3.4-7], [$E|X-Y|$（三角形密度）], [对称性 + 二重积分],
  [第十周], [3.4-9], [离散均匀的 $E|X-Y|$], [$(m^2-1)/(3m)$],
  [第十周], [3.4-11], [条件期望 $E(Y|X)$], [$f_(Y|X)=f\/f_X$ 后积分],
  [第十周], [3.4-15], [均匀分布 max / min], [$E Y=n theta/(n+1)$，$E Z=theta/(n+1)$],
  [第十周], [3.4-17], [库存 / 条件期望], [$E L=1000 E[min]+500 E[(X-Y)^+]$],
)

#example("第九周 2.1-5：指数分布的矩与偏度峰度")[
  #strong[题目]：设 $X ~ "Exp"(lambda)$，求 $mu_k=op("E")(X^k)$、中心矩、变异系数、偏度与峰度。

  #strong[解] 由 $integral_0^(+oo) x^k lambda "e"^(-lambda x) dif x=k!/lambda^k$，得
  $ mu_k = frac(k!, lambda^k), quad mu_1=frac(1,lambda), mu_2=frac(2,lambda^2), mu_3=frac(6,lambda^3), mu_4=frac(24,lambda^4). $
  中心矩：
  $ mu_2=frac(1,lambda^2), quad mu_3=frac(2,lambda^3), quad mu_4=frac(9,lambda^4). $
  故变异系数 $C V=sigma\/mu=1$，偏度 $A=mu_3\/sigma^3=2$，峰度 $B=mu_4\/sigma^4=9$（超额峰度 $B-3=6$）。
  指数分布右偏、尖峰厚尾，这正是它不适合直接当“寿命”模型的原因之一。
]

#example("第九周 2.1-8：卡方(2) 的分布函数与分位数")[
  #strong[题目]：设 $X$ 的密度为 $f(x)=frac(1,2)"e"^(-x/2)$（$x>0$），求 $F(x)$ 与 $x_(0.1),x_(0.5),x_(0.9)$。

  #strong[解] $x<=0$ 时 $F=0$；$x>0$ 时
  $ F(x)=integral_0^x frac(1,2)"e"^(-t/2) dif t=1-"e"^(-x/2). $
  令 $1-"e"^(-x/2)=p$，得 $x_p=-2ln(1-p)$。所以
  $ x_(0.1)=0.2107, quad x_(0.5)=1.3863, quad x_(0.9)=4.6052. $
]

#example("第九周 2.1-11：正态分位数")[
  #strong[题目]：设 $X ~ N(4000,60^2)$，求 $x$ 使 $P(X>x)=0.05$。

  #strong[解] 标准化 $Z=(X-4000)\/60$，则 $P(Z>(x-4000)\/60)=0.05$，故 $(x-4000)\/60=z_(0.05)=1.645$，
  $ x=4000+60 times 1.645=4098.7. $
]

#example("第九周 3.3-6：U(0,1)+Exp(1) 的卷积")[
  #strong[题目]：设 $X ~ U(0,1)$，$Y ~ "Exp"(1)$，且独立，求 $Z=X+Y$ 的密度。

  #strong[解] 由卷积公式 $f_Z(z)=integral_0^1 f_Y(z-x) dif x$，被积函数非零要求 $z-x>0$。
  + $0<z<1$：$x in (0,z)$，
    $ f_Z(z)=integral_0^z "e"^(-(z-x)) dif x=1-"e"^(-z); $
  + $z>=1$：$x in (0,1)$，
    $ f_Z(z)=integral_0^1 "e"^(-(z-x)) dif x="e"^(-z)("e"-1). $
  其余为 0。注意分段点是 $z=1$（$X$ 的上界）。
]

#example("第十周 3.4-15：均匀分布的最大值与最小值")[
  #strong[题目]：设 $X_1,dots,X_n$ 独立同分布，均服从 $U(0,theta)$。令 $Y=max X_i$，$Z=min X_i$，求 $E Y$ 与 $E Z$。

  #strong[解] $F(x)=x/theta$（$0<x<theta$），故
  $ F_Y(y)=(y/theta)^n, quad E Y=integral_0^theta y dot n y^(n-1)/theta^n dif y=frac(n theta,n+1); $
  $ F_Z(z)=1-(1-z/theta)^n, quad E Z=integral_0^theta z dot n (1-z/theta)^(n-1)/theta dif z=frac(theta,n+1). $
  直观：$n$ 个点把区间分成 $n+1$ 段，平均每段长 $theta/(n+1)$；最小值到 0 的距离、最大值到 $theta$ 的距离都约为一段。
]

#example("第十周 3.4-7：三角形密度下的 E|X−Y|")[
  #strong[题目]：设 $(X,Y)$ 的密度为 $f(x,y)=2$（$0<y<x<1$），求 $E|X-Y|$。

  #strong[解] 在支撑域上 $x>y$，故 $|X-Y|=X-Y$。
  $ op("E")X=integral_0^1 integral_0^x x dot 2 dif y dif x=frac(2,3), quad
    op("E")Y=integral_0^1 integral_0^x y dot 2 dif y dif x=frac(1,3). $
  所以
  $ op("E")|X-Y|=frac(2,3)-frac(1,3)=frac(1,3). $
]

#example("第十周 3.4-17：库存问题的条件期望")[
  #strong[题目]：某商店每周进货量 $X ~ U(10,20)$，需求量 $Y ~ U(10,20)$，且相互独立。每售出一单位获利 1000 元；
  若需求超过进货量，可从其他商店调剂，每单位获利 500 元。求周平均利润。

  #strong[解] 利润
  $ L=1000 min(X,Y)+500 (Y-X)^+. $
  由 $X,Y$ 独立同分布 $U(10,20)$，
  $ op("E") min(X,Y)=10+frac(10,3)=frac(40,3), quad op("E")(Y-X)^+=frac(10,6)=frac(5,3). $
  故
  $ op("E")L=1000 times frac(40,3)+500 times frac(5,3) approx 14166.67 "(元)". $
  这里用了“条件期望 / 全期望”的思想：先固定 $X=x$，对 $Y$ 求条件期望，再对 $X$ 求平均。
]

