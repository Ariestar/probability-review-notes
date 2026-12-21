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


== 统计三大分布与抽样分布总表

#block(inset: 0em, breakable: true)[
  #set text(size: 8.3pt)
  #table(
    columns: (0.65fr, 2.0fr, 1.35fr, 1.75fr),
    align: (left, left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([分布], [构造（独立）], [期望 / 方差], [上分位数与性质]),
    [$chi^2(n)$], [$sum_(i=1)^n Z_i^2$，$Z_i$ iid $N(0,1)$；$Gamma(n\/2,1\/2)$], [$n$ ; $2n$], [$P(chi^2>chi^2_alpha(n))=alpha$；可加；不对称],
    [$t(n)$], [$Z \/ sqrt(Y\/n)$，$Z~N(0,1)$ 与 $Y~chi^2(n)$ 独立], [$0$ ($n>1$) ; $n\/(n-2)$ ($n>2$)], [$P(T>t_alpha(n))=alpha$；$t_(1-alpha)=-t_alpha$；$T^2~F(1,n)$],
    [$F(m,n)$], [$frac(X\/m,Y\/n)$，$X~chi^2(m)$、$Y~chi^2(n)$ 独立], [$n\/(n-2)$ ($n>2$), 方差见正文], [$P(F>f_alpha(m,n))=alpha$；$1\/F~F(n,m)$；$f_(m,n)(1-alpha)=1\/f_(n,m)(alpha)$],
  )
]

#block(inset: 0em, breakable: true)[
  #set text(size: 8.3pt)
  #table(
    columns: (1.3fr, 1.55fr, 0.95fr, 1.6fr),
    align: (left, left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([条件], [统计量], [分布], [备注]),
    [$X~N(mu,sigma^2)$], [$overline(X)$], [$N(mu,sigma^2\/n)$], [标准化 $frac(overline(X)-mu,sigma\/sqrt(n))~N(0,1)$],
    [$X~N(mu,sigma^2)$], [$frac((n-1)S^2,sigma^2)$], [$chi^2(n-1)$], [$overline(X)$ 与 $S^2$ 独立],
    [$X~N(mu,sigma^2)$], [$frac(overline(X)-mu,S\/sqrt(n))$], [$t(n-1)$], [$sigma$ 未知时用],
    [两正态总体], [$frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2)$], [$F(n_1-1,n_2-1)$], [方差比的枢轴量],
    [两正态等方差], [$frac(overline(X)-overline(Y)-(mu_1-mu_2),S_w sqrt(1\/n_1+1\/n_2))$], [$t(n_1+n_2-2)$], [$S_w^2=frac((n_1-1)S_1^2+(n_2-1)S_2^2,n_1+n_2-2)$],
  )
]

== 区间估计总表

#block(inset: 0em, breakable: true)[
  #set text(size: 8.2pt)
  #table(
    columns: (1.35fr, 1.45fr, 2.65fr),
    align: (left, left, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([场景], [枢轴量], [置信水平 $1-alpha$ 的区间]),
    [单正态 $mu$，$sigma$ 已知], [$frac(overline(X)-mu,sigma\/sqrt(n))~N(0,1)$], [$overline(X) +- u_(alpha\/2) sigma\/sqrt(n)$],
    [单正态 $mu$，$sigma$ 未知], [$frac(overline(X)-mu,S\/sqrt(n))~t(n-1)$], [$overline(X) +- t_(alpha\/2)(n-1) S\/sqrt(n)$],
    [单正态 $sigma^2$，$mu$ 未知], [$frac((n-1)S^2,sigma^2)~chi^2(n-1)$], [$[frac((n-1)S^2,chi^2_(alpha\/2)(n-1)), frac((n-1)S^2,chi^2_(1-alpha\/2)(n-1))]$],
    [单正态 $sigma^2$，$mu$ 已知], [$frac(n hat(sigma)^2,sigma^2)~chi^2(n)$], [$[frac(n hat(sigma)^2,chi^2_(alpha\/2)(n)), frac(n hat(sigma)^2,chi^2_(1-alpha\/2)(n))]$],
    [两正态 $mu_1-mu_2$，方差已知], [$U~N(0,1)$], [$overline(X)-overline(Y) +- u_(alpha\/2)sqrt(sigma_1^2\/n_1+sigma_2^2\/n_2)$],
    [两正态 $mu_1-mu_2$，方差未知相等], [$T~t(n_1+n_2-2)$], [$overline(X)-overline(Y) +- t_(alpha\/2)(n_1+n_2-2) S_w sqrt(1\/n_1+1\/n_2)$],
    [两正态 $mu_1-mu_2$，$sigma_1^2\/sigma_2^2=b^2$], [$T~t(n_1+n_2-2)$], [$overline(X)-overline(Y) +- t_(alpha\/2) S_b sqrt(b^2\/n_1+1\/n_2)$],
    [两正态方差比 $sigma_1^2\/sigma_2^2$], [$F(n_1-1,n_2-1)$], [$[frac(S_1^2\/S_2^2,f_(alpha\/2)(n_1-1,n_2-1)), frac(S_1^2\/S_2^2,f_(1-alpha\/2)(n_1-1,n_2-1))]$],
    [非正态 $mu$，$n$ 大], [$frac(overline(X)-mu,S\/sqrt(n)) approx N(0,1)$], [$overline(X) +- z_(alpha\/2) S\/sqrt(n)$],
  )
]


== 假设检验总表

记上侧分位数为 $u_alpha,t_alpha(n),chi^2_alpha(n),f_alpha(m,n)$，即 $P(T>t_alpha)=alpha$ 等；课件中的下侧分位数 $u_(1-alpha)=u_alpha$。

#block(inset: 0em, breakable: true)[
  #set text(size: 8.0pt)
  #table(
    columns: (1.35fr, 1.55fr, 1.55fr, 1.35fr),
    align: (left, left, left, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([场景 / $H_0$], [检验统计量及 $H_0$ 下分布], [双侧拒绝域], [单侧拒绝域]),
    [单正态 $mu=mu_0$，$sigma$ 已知], [$Z=frac(overline(X)-mu_0,sigma_0\/sqrt(n)) ~ N(0,1)$], [$|Z|>u_(alpha\/2)$], [右 $Z>u_alpha$；左 $Z<-u_alpha$],
    [单正态 $mu=mu_0$，$sigma$ 未知], [$T=frac(overline(X)-mu_0,S\/sqrt(n)) ~ t(n-1)$], [$|T|>t_(alpha\/2)(n-1)$], [右 $T>t_alpha(n-1)$；左 $T<-t_alpha(n-1)$],
    [单正态 $sigma^2=sigma_0^2$，$mu$ 已知], [$chi^2=frac(sum(X_i-mu_0)^2,sigma_0^2) ~ chi^2(n)$], [$chi^2>chi^2_(alpha\/2)(n)$ 或 $chi^2<chi^2_(1-alpha\/2)(n)$], [右 $chi^2>chi^2_alpha(n)$；左 $chi^2<chi^2_(1-alpha)(n)$],
    [单正态 $sigma^2=sigma_0^2$，$mu$ 未知], [$chi^2=frac((n-1)S^2,sigma_0^2) ~ chi^2(n-1)$], [$chi^2>chi^2_(alpha\/2)(n-1)$ 或 $chi^2<chi^2_(1-alpha\/2)(n-1)$], [右 $chi^2>chi^2_alpha(n-1)$；左 $chi^2<chi^2_(1-alpha)(n-1)$],
    [两正态 $mu_1-mu_2=mu_0$，方差已知], [$U=frac(overline(X)-overline(Y)-mu_0,sqrt(sigma_1^2\/n+sigma_2^2\/m)) ~ N(0,1)$], [$|U|>u_(alpha\/2)$], [右 $U>u_alpha$；左 $U<-u_alpha$],
    [两正态 $mu_1-mu_2=mu_0$，方差未知相等], [$T_w=frac(overline(X)-overline(Y)-mu_0,S_w sqrt(1\/n+1\/m)) ~ t(n+m-2)$], [$|T_w|>t_(alpha\/2)(n+m-2)$], [右 $T_w>t_alpha$；左 $T_w<-t_alpha$],
    [成对数据 $mu_Z=0$], [$T_Z=frac(overline(Z),S_Z\/sqrt(n)) ~ t(n-1)$], [$|T_Z|>t_(alpha\/2)(n-1)$], [右 $T_Z>t_alpha$；左 $T_Z<-t_alpha$],
    [两正态方差比 $sigma_1^2=sigma_2^2$], [$F=S_1^2\/S_2^2 ~ F(n-1,m-1)$], [$F>f_(alpha\/2)(n-1,m-1)$ 或 $F<f_(1-alpha\/2)(n-1,m-1)$], [右 $F>f_alpha$；左 $F<f_(1-alpha)$],
    [大样本 / 比例，$H_0:p=p_0$], [$Z=frac(hat(p)-p_0,sqrt(p_0(1-p_0)\/n)) approx N(0,1)$], [$|Z|>u_(alpha\/2)$], [右 $Z>u_alpha$；左 $Z<-u_alpha$],
  )
]

#note("假设检验与置信区间的关系")[
  对正态总体均值的双侧检验：在水平 $alpha$ 下拒绝 $H_0:mu=mu_0$，当且仅当 $mu_0$ 不在 $mu$ 的 $1-alpha$ 置信区间内。
  单侧检验对应单侧置信限；方差检验对应方差置信区间。$p$ 值是拒绝 $H_0$ 的最小显著性水平。
]

== 课件作业题精选（第九、十周）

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
  设 $X ~ "Exp"(lambda)$，求 $mu_k=op("E")(X^k)$、中心矩、变异系数、偏度与峰度。

  #strong[解] 由 $integral_0^(+oo) x^k lambda "e"^(-lambda x) dif x=k!/lambda^k$，得
  $ mu_k = frac(k!, lambda^k), quad mu_1=frac(1,lambda), mu_2=frac(2,lambda^2), mu_3=frac(6,lambda^3), mu_4=frac(24,lambda^4). $
  中心矩：
  $ mu_2=frac(1,lambda^2), quad mu_3=frac(2,lambda^3), quad mu_4=frac(9,lambda^4). $
  故变异系数 $C V=sigma\/mu=1$，偏度 $A=mu_3\/sigma^3=2$，峰度 $B=mu_4\/sigma^4=9$（超额峰度 $B-3=6$）。
  指数分布右偏、尖峰厚尾，这正是它不适合直接当“寿命”模型的原因之一。
]

#example("第九周 2.1-8：卡方(2) 的分布函数与分位数")[
  设 $X$ 的密度为 $f(x)=frac(1,2)"e"^(-x/2)$（$x>0$），求 $F(x)$ 与 $x_(0.1),x_(0.5),x_(0.9)$。

  #strong[解] $x<=0$ 时 $F=0$；$x>0$ 时
  $ F(x)=integral_0^x frac(1,2)"e"^(-t/2) dif t=1-"e"^(-x/2). $
  令 $1-"e"^(-x/2)=p$，得 $x_p=-2ln(1-p)$。所以
  $ x_(0.1)=0.2107, quad x_(0.5)=1.3863, quad x_(0.9)=4.6052. $
]

#example("第九周 2.1-11：正态分位数")[
  设 $X ~ N(4000,60^2)$，求 $x$ 使 $P(X>x)=0.05$。

  #strong[解] 标准化 $Z=(X-4000)\/60$，则 $P(Z>(x-4000)\/60)=0.05$，故 $(x-4000)\/60=z_(0.05)=1.645$，
  $ x=4000+60 times 1.645=4098.7. $
]

#example("第九周 3.3-6：U(0,1)+Exp(1) 的卷积")[
  设 $X ~ U(0,1)$，$Y ~ "Exp"(1)$，且独立，求 $Z=X+Y$ 的密度。

  #strong[解] 由卷积公式 $f_Z(z)=integral_0^1 f_Y(z-x) dif x$，被积函数非零要求 $z-x>0$。
  + $0<z<1$：$x in (0,z)$，
    $ f_Z(z)=integral_0^z "e"^(-(z-x)) dif x=1-"e"^(-z); $
  + $z>=1$：$x in (0,1)$，
    $ f_Z(z)=integral_0^1 "e"^(-(z-x)) dif x="e"^(-z)("e"-1). $
  其余为 0。注意分段点是 $z=1$（$X$ 的上界）。
]

#example("第十周 3.4-15：均匀分布的最大值与最小值")[
  设 $X_1,dots,X_n$ 独立同分布，均服从 $U(0,theta)$。令 $Y=max X_i$，$Z=min X_i$，求 $E Y$ 与 $E Z$。

  #strong[解] $F(x)=x/theta$（$0<x<theta$），故
  $ F_Y(y)=(y/theta)^n, quad E Y=integral_0^theta y dot n y^(n-1)/theta^n dif y=frac(n theta,n+1); $
  $ F_Z(z)=1-(1-z/theta)^n, quad E Z=integral_0^theta z dot n (1-z/theta)^(n-1)/theta dif z=frac(theta,n+1). $
  直观：$n$ 个点把区间分成 $n+1$ 段，平均每段长 $theta/(n+1)$；最小值到 0 的距离、最大值到 $theta$ 的距离都约为一段。
]

#example("第十周 3.4-7：三角形密度下的 E|X−Y|")[
  设 $(X,Y)$ 的密度为 $f(x,y)=2$（$0<y<x<1$），求 $E|X-Y|$。

  #strong[解] 在支撑域上 $x>y$，故 $|X-Y|=X-Y$。
  $ op("E")X=integral_0^1 integral_0^x x dot 2 dif y dif x=frac(2,3), quad
    op("E")Y=integral_0^1 integral_0^x y dot 2 dif y dif x=frac(1,3). $
  所以
  $ op("E")|X-Y|=frac(2,3)-frac(1,3)=frac(1,3). $
]

#example("第十周 3.4-17：库存问题的条件期望")[
  某商店每周进货量 $X ~ U(10,20)$，需求量 $Y ~ U(10,20)$，且相互独立。每售出一单位获利 1000 元；
  若需求超过进货量，可从其他商店调剂，每单位获利 500 元。求周平均利润。

  #strong[解] 利润
  $ L=1000 min(X,Y)+500 (Y-X)^+. $
  由 $X,Y$ 独立同分布 $U(10,20)$，
  $ op("E") min(X,Y)=10+frac(10,3)=frac(40,3), quad op("E")(Y-X)^+=frac(10,6)=frac(5,3). $
  故
  $ op("E")L=1000 times frac(40,3)+500 times frac(5,3) approx 14166.67 "(元)". $
  这里用了“条件期望 / 全期望”的思想：先固定 $X=x$，对 $Y$ 求条件期望，再对 $X$ 求平均。
]

== 考前 30 分钟速记

=== 七章易混概念对照

#table(
  columns: (1.1fr, 1.55fr, 1.55fr),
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
  [依概率收敛 vs 依分布收敛], [前者要求差趋于 0；后者只看分布函数], [依概率 ⇒ 依分布；极限为常数时等价],
  [大数定律 vs 中心极限定理], [LLN 给 $overline(X)_n ->p mu$；CLT 给 $sqrt(n)(overline(X)_n-mu)$ 的分布], [一个管位置，一个管波动形状],
  [样本方差 $S^2$ vs $B_2$], [$S^2$ 分母 $n-1$ 无偏；$B_2$ 分母 $n$ 有偏], [$B_2=frac(n-1,n)S^2$；矩估计给 $B_2$],
  [$chi^2,t,F$], [$chi^2$：正态平方和；$t$：正态除以 $sqrt(chi^2\/n)$；$F$：两个 $chi^2$ 之比], [看“零件”识别；注意自由度顺序],
  [矩估计 vs MLE], [矩估计替换矩；MLE 最大化似然], [矩估计不一定唯一；MLE 可边界 / 不唯一],
  [无偏 vs 相合], [无偏看期望；相合看 $n->oo$ 依概率收敛], [无偏不一定相合（如 $X_1$）；相合不一定无偏],
  [UMVUE vs 有效估计], [有效估计达到 C-R 下界；UMVUE 是所有无偏中方差最小], [有效 ⇒ UMVUE，反之不一定],
  [C-R 下界 vs 真实方差], [下界未必能达到], [$S^2$：$op("Var")=2sigma^4\/(n-1)>2sigma^4\/n$],
  [置信水平 vs 置信区间], [置信水平是覆盖概率；置信区间是随机区间], [$theta$ 固定、区间随机；不能说 $P(theta in [a,b])=0.95$],
  [$z$ 区间 vs $t$ 区间], [$sigma$ 已知用 $z$；$sigma$ 未知用 $t(n-1)$], [自由度是 $n-1$，别写成 $n$],
  [单侧 vs 双侧分位数], [单侧 95% 用 $z_(0.05)$；双侧 95% 用 $z_(0.025)$], [双侧 90% 也用 $z_(0.05)$],
  [统计量 vs 枢轴量], [统计量不含未知参数；枢轴量含参数但分布已知], [枢轴量用来反解参数],
  [估计量 vs 估计值], [估计量是随机变量；估计值是观测后的数], [$hat(theta)(bold(X))$ vs $hat(theta)(bold(x))$],
  [$H_0$ vs $H_1$], [地位不对称；$H_0$ 受保护，$H_1$ 是待证明的备择], [控制第一类错误；想证明的放 $H_1$],
  [第一类 vs 第二类错误], [弃真：$H_0$ 真却拒绝；存伪：$H_1$ 真却不拒绝], [$alpha=P_("H0")(X in W)$；$beta=P_("H1")(X in W^c)$],
  [$p$ 值 vs $alpha$], [$p$ 值是 $H_0$ 下观测更极端的概率；$alpha$ 是事先定的水平], [$p<=alpha$ 拒绝；$p$ 不是 $P(H_0 mid "数据")$],
  [不拒绝 $H_0$ vs 接受 $H_0$], [前者只表示证据不足；后者把“未拒绝”误当成“证明为真”], [规范表述：“不拒绝 $H_0$”],
  [配对 t vs 独立两样本 t], [配对作差，自由度 $n-1$；独立两样本合并，自由度 $n+m-2$], [同一对象两次测量 / 天然成对 → 配对],
  [双侧 vs 单侧检验], [双侧两端各 $alpha\/2$；单侧一端 $alpha$], [由 $H_1$ 方向决定，不能看数据临时改],
)

=== 必背公式卡

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + $P(B mid A)=frac(P(A B),P(A))$；$P(A B)=P(A)P(B mid A)$。
  + $P(B)=sum_i P(A_i)P(B mid A_i)$；$P(A_i mid B)=frac(P(A_i)P(B mid A_i),sum_j P(A_j)P(B mid A_j))$。
  + $B(n,p)$：$C_n^k p^k q^(n-k)$；$P(lambda)$：$lambda^k "e"^(-lambda)/k!$；$H(N,M,n)$：$C_M^k C_(N-M)^(n-k)/C_N^n$。
  + $G(p)$：$q^(k-1)p$；$U(a,b)$：$1/(b-a)$；$"Exp"(lambda)$：$lambda "e"^(-lambda x)$。
  + $N(mu,sigma^2)$ 标准化：$Z=(X-mu)/sigma$，$P(a<=X<=b)=Phi((b-mu)/sigma)-Phi((a-mu)/sigma)$。
  + 卷积：$f_(X+Y)(z)=integral f_X(x)f_Y(z-x) dif x$（独立）。
  + 极值：$F_max=[F]^n$，$F_min=1-[1-F]^n$。
  + 变换：$f_Y(y)=f_X(g^(-1)(y)) abs(dif g^(-1)(y)/dif y)$。
  + $op("E")(g(X))=sum g(x_k)p_k$ 或 $integral g(x)f(x) dif x$。
  + $op("Var")(X)=op("E")(X^2)-(op("E")X)^2$；$op("Var")(a X+b)=a^2op("Var")(X)$。
  + $op("Cov")(X,Y)=op("E")(X Y)-op("E")X op("E")Y$；$rho=op("Cov")/(sigma_X sigma_Y)$，$|rho|<=1$。
  + 二元正态条件：$X mid Y=y ~ N(mu_1+rho frac(sigma_1,sigma_2)(y-mu_2), sigma_1^2(1-rho^2))$。
  + 大数定律：$overline(X)_n ->p mu$；Chebyshev 证明核心 $op("Var")overline(X)=sigma^2\/n$。
  + 中心极限定理：$frac(S_n-n mu,sqrt(n)sigma) ->d N(0,1)$；二项加 $±0.5$ 连续性修正。
  + 三大分布：$sum Z_i^2~chi^2(n)$；$frac(Z,sqrt(Y\/n))~t(n)$；$frac(X\/m,Y\/n)~F(m,n)$。
  + 抽样定理：$overline(X)~N(mu,sigma^2\/n)$；$frac((n-1)S^2,sigma^2)~chi^2(n-1)$；$overline(X) perp S^2$。
  + 评价估计：$op("E")hat(theta)=theta$（无偏）；$op("MSE")=op("Var")+op("Bias")^2$；$hat(theta)->p theta$（相合）。
  + $op("MSE")$、Fisher 信息：$I(theta)=op("E")[(partial ln f\/partial theta)^2]=-op("E")[partial^2 ln f\/partial theta^2]$。
  + C-R 下界：$op("Var")T >= [g'(theta)]^2\/[n I(theta)]$；有效估计达到下界。
  + 均值区间：$overline(X)+-u_(alpha\/2)sigma\/sqrt(n)$（已知）；$overline(X)+-t_(alpha\/2)(n-1)S\/sqrt(n)$（未知）。
  + 方差区间：$[frac((n-1)S^2,chi^2_(alpha\/2)(n-1)), frac((n-1)S^2,chi^2_(1-alpha\/2)(n-1))]$。
  + 两类错误：$alpha(theta)=P_theta(X in W)$（$theta in Theta_0$）；$beta(theta)=P_theta(X in W^c)$（$theta in Theta_1$）；功效 $g_W(theta)=P_theta(X in W)$。
  + $p$ 值：$H_0$ 下统计量比观测值更极端的概率；$p<=alpha$ 拒绝 $H_0$。
  + 单正态均值检验：$sigma$ 已知 $Z~N(0,1)$；$sigma$ 未知 $T~t(n-1)$。
  + 单正态方差检验：$mu$ 已知 $chi^2~chi^2(n)$；$mu$ 未知 $chi^2~chi^2(n-1)$。
  + 两样本：方差已知 $U~N(0,1)$；未知相等 $T_w~t(n+m-2)$；方差比 $F~F(n-1,m-1)$；成对 $T_Z~t(n-1)$。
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
  [是固定有限 $n$ 还是 $n->oo$？], [极限定理：LLN / CLT；区间估计用分位数], [有限样本：直接求分布 / 期望],
  [总体分布已知吗？参数是否已知？], [参数估计 / 区间估计；选 $z$ 或 $t$ / $chi^2$ / $F$], [非参数：经验分布或大样本近似],
  [要“点估计”还是“区间估计”？], [点估计：矩估计 / MLE；区间：枢轴量], [评价好坏：无偏 / 有效 / 相合 / MSE],
  [要“判断断言是否成立”吗？], [假设检验：写 $H_0,H_1$，选 $Z/t/chi^2/F$，定拒绝域], [注意单双侧、两类错误、$p$ 值解释],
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


=== 极限定理与抽样分布

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 依概率：$forall epsilon>0, P(|X_n-X|>=epsilon)->0$；依分布：$F_n(x)->F(x)$（连续点）；几乎处处：$P(lim X_n=X)=1$。
  + 收敛关系：几乎处处 ⇒ 依概率 ⇒ 依分布；依分布 + 极限为常数 ⇔ 依概率。
  + Chebyshev：$P(|X-op("E")X|>=epsilon) <= op("Var")X\/epsilon^2$。
  + Chebyshev LLN：iid，$op("E")X=mu$，$op("Var")X=sigma^2$，则 $overline(X)_n ->p mu$。
  + Khinchin LLN：iid，$op("E")|X|<oo$，则 $overline(X)_n ->p mu$。
  + Levy–Lindberg CLT：iid，$op("E")X=mu$，$op("Var")X=sigma^2$，则 $sqrt(n)(overline(X)_n-mu)\/sigma ->d N(0,1)$。
  + 二项正态逼近：$S_n~B(n,p)$，$n p,n q>=5$ 时 $S_n approx N(n p,n p q)$，离散概率加 $±0.5$ 修正。
  + 样本统计量：$overline(X)=frac(1,n)sum X_i$；$S^2=frac(1,n-1)sum(X_i-overline(X))^2$；$A_k=frac(1,n)sum X_i^k$；$B_k=frac(1,n)sum(X_i-overline(X))^k$。
  + $chi^2(n)$：$op("E")=n$，$op("Var")=2n$；$t(n)$：$op("E")=0$（$n>1$），$op("Var")=n\/(n-2)$（$n>2$）；$F(m,n)$：$op("E")=n\/(n-2)$（$n>2$）。
  + 正态抽样定理：$overline(X)~N(mu,sigma^2\/n)$；$frac((n-1)S^2,sigma^2)~chi^2(n-1)$；$overline(X)$ 与 $S^2$ 独立。
  + 两样本：$frac(S_1^2\/sigma_1^2,S_2^2\/sigma_2^2)~F(n_1-1,n_2-1)$；等方差合并 $t(n_1+n_2-2)$。
]

=== 参数估计与区间估计

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 无偏：$op("E")hat(theta)=theta$；渐近无偏：$lim op("E")hat(theta)=theta$。
  + 相合：$hat(theta)->p theta$；充分条件：偏差 $->0$ 且方差 $->0$。
  + $op("MSE")(hat(theta))=op("Var")(hat(theta))+[op("Bias")(hat(theta))]^2$。
  + 矩估计：$A_k ->p op("E")X^k$；用样本矩替换总体矩；$hat(mu)=overline(X)$，$hat(sigma)^2=frac(1,n)sum(X_i-overline(X))^2$。
  + MLE：$L(theta)=product f(x_i;theta)$，$l(theta)=ln L$，$dot(l)(theta)=0$；不变性 $hat(g(theta))=g(hat(theta))$。
  + Fisher 信息：$I(theta)=op("E")[(partial ln f\/partial theta)^2]=-op("E")[partial^2 ln f\/partial theta^2]$；样本信息 $n I(theta)$。
  + C-R：$op("Var")T >= [g'(theta)]^2\/[n I(theta)]$；有效估计达到下界；有效 ⇒ UMVUE，反之不一定。
  + 单正态 $mu$：$overline(X)+-u_(alpha\/2)sigma\/sqrt(n)$（$sigma$ 已知）；$overline(X)+-t_(alpha\/2)(n-1)S\/sqrt(n)$（$sigma$ 未知）。
  + 单正态 $sigma^2$：$[frac((n-1)S^2,chi^2_(alpha\/2)(n-1)), frac((n-1)S^2,chi^2_(1-alpha\/2)(n-1))]$（$mu$ 未知）。
  + 两正态均值差：等方差 $overline(X)-overline(Y)+-t_(alpha\/2)(n_1+n_2-2)S_w sqrt(1\/n_1+1\/n_2)$。
  + 方差比：$[frac(S_1^2\/S_2^2,f_(alpha\/2)), frac(S_1^2\/S_2^2,f_(1-alpha\/2))]$，自由度 $(n_1-1,n_2-1)$。
  + 非正态大样本：$overline(X)+-z_(alpha\/2)S\/sqrt(n)$（$n$ 大）。
]


=== 假设检验

#block(fill: rgb("#F7F9FC"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + 两类错误：第一类（弃真）概率 $alpha(theta)=P_theta(X in W)$；第二类（存伪）概率 $beta(theta)=P_theta(X in W^c)$；功效 $g_W(theta)=P_theta(X in W)=1-beta(theta)$（$theta in Theta_1$）。
  + 水平 $alpha$：$P_theta(X in W)<=alpha$，$forall theta in Theta_0$；$p$ 值：$H_0$ 下统计量更极端的概率，$p<=alpha$ 拒绝。
  + 单正态均值（$sigma$ 已知）：$Z=frac(overline(X)-mu_0,sigma_0\/sqrt(n))$；双侧 $|Z|>u_(alpha\/2)$，右侧 $Z>u_alpha$，左侧 $Z<-u_alpha$。
  + 单正态均值（$sigma$ 未知）：$T=frac(overline(X)-mu_0,S\/sqrt(n))~t(n-1)$；双侧 $|T|>t_(alpha\/2)(n-1)$。
  + 单正态方差（$mu$ 已知）：$chi^2=frac(sum(X_i-mu_0)^2,sigma_0^2)~chi^2(n)$；右侧 $chi^2>chi^2_alpha(n)$。
  + 单正态方差（$mu$ 未知）：$chi^2=frac((n-1)S^2,sigma_0^2)~chi^2(n-1)$；双侧 $chi^2>chi^2_(alpha\/2)$ 或 $chi^2<chi^2_(1-alpha\/2)$。
  + 两正态均值差（方差已知）：$U=frac(overline(X)-overline(Y)-mu_0,sqrt(sigma_1^2\/n+sigma_2^2\/m))~N(0,1)$。
  + 两正态均值差（方差未知相等）：$T_w=frac(overline(X)-overline(Y)-mu_0,S_w sqrt(1\/n+1\/m))~t(n+m-2)$。
  + 成对数据：$Z_i=X_i-Y_i$，$T_Z=frac(overline(Z),S_Z\/sqrt(n))~t(n-1)$。
  + 两正态方差比：$F=S_1^2\/S_2^2~F(n-1,m-1)$；双侧 $F>f_(alpha\/2)$ 或 $F<f_(1-alpha\/2)$；单侧相应取右 / 左尾。
  + 大样本比例：$Z=frac(hat(p)-p_0,sqrt(p_0(1-p_0)\/n)) approx N(0,1)$。
  + 结论：拒绝 $H_0$ 有显著证据支持 $H_1$；不拒绝 $H_0$ 只是证据不足；双侧 $Z\/t$ 检验与 $1-alpha$ 置信区间结论一致。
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
  + #strong[依分布 vs 依概率]：$X_n ->d X$ 不推出 $X_n-X ->p 0$；只有极限为常数时二者等价。
  + #strong[CLT 标准化]：别漏 $sqrt(n)$；二项分布标准差是 $sqrt(n p q)$，不是 $n p q$。
  + #strong[连续性修正]：$P(S_n>=k)$ 用 $k-0.5$，$P(S_n<=k)$ 用 $k+0.5$；不要写反。
  + #strong[大数定律条件]：Chebyshev 需二阶矩；Khinchin 只需一阶矩；两者结论都是 $overline(X)_n ->p mu$。
  + #strong[样本方差]：$S^2$ 分母 $n-1$ 无偏；矩估计 / MLE 的方差估计分母 $n$，有偏但相合。
  + #strong[$chi^2$ 自由度]：$overline(X)$ 用掉一个自由度，$frac((n-1)S^2,sigma^2)~chi^2(n-1)$；$mu$ 已知时才是 $n$。
  + #strong[$t$ 分布构造]：分母是 $sqrt(Y\/n)$，$Y~chi^2(n)$；不是 $chi^2$ 本身；$T^2~F(1,n)$。
  + #strong[$F$ 分布自由度顺序]：$F(m,n)$ 分子自由度在前；$f_(m,n)(1-alpha)=1\/f_(n,m)(alpha)$ 要交换自由度。
  + #strong[矩估计不唯一]：$E X$ 与参数无关时改用二阶矩；解出的估计要在参数空间内。
  + #strong[MLE 边界]：均匀分布似然含示性函数，最大值常在边界；不要直接求导出错。
  + #strong[MLE 不唯一]：$U(theta,theta+1)$ 的 MLE 是一整段区间；$U(0,theta)$ 的 MLE 是最大值。
  + #strong[无偏 ≠ 相合]：$X_1$ 无偏但不相合；有偏估计（MLE 方差）可能相合且 MSE 更小。
  + #strong[相合 ≠ 无偏]：$S^2$ 无偏；$B_2$ 有偏但相合；$hat(lambda)=1\/overline(X)$ 有偏但相合。
  + #strong[C-R 条件]：均匀分布支撑依赖参数，不满足正则条件，不能直接套 C-R。
  + #strong[C-R 下界不等于 UMVUE 方差]：下界不一定达到（正态方差 $S^2$）；有效 ⇒ UMVUE，反之不一定。
  + #strong[置信水平解释]：$theta$ 固定、区间随机；不能说“$theta$ 落在该区间概率 95%”。
  + #strong[$z$ vs $t$]：看 $sigma$ 是否已知，不是看 $n$ 大不大；$sigma$ 未知用 $t(n-1)$（小样本、正态）。
  + #strong[单双侧分位数]：单侧 95% 用 $z_(0.05)$；双侧 95% 用 $z_(0.025)$；双侧 90% 用 $z_(0.05)$。
  + #strong[两样本均值差]：只有方差未知但相等才合并 $S_w$；自由度 $n_1+n_2-2$。
  + #strong[方差比区间]：下限除以较大的 $f_(alpha\/2)$，上限除以较小的 $f_(1-alpha\/2)$。
  + #strong[假设检验结论]：只能“拒绝 $H_0$”或“不拒绝 $H_0$”，不能写“接受/证明 $H_0$”。
  + #strong[$p$ 值解释]：$p$ 值是 $H_0$ 下比观测值更极端的概率，不是 $P(H_0 "为真" mid "数据")$。
  + #strong[两类错误]：第一类错误只在 $H_0$ 为真时谈，第二类错误只在 $H_1$ 为真时谈；不要把 $alpha,beta$ 弄反。
  + #strong[单双侧]：单侧用 $alpha$ 临界值，双侧用 $alpha\/2$；$p$ 值也必须与方向一致。
  + #strong[单正态均值检验]：$sigma$ 已知用 $Z$；$sigma$ 未知用 $t(n-1)$；总体非正态小样本不能用 $t$。
  + #strong[单正态方差检验]：$mu$ 已知自由度 $n$，$mu$ 未知自由度 $n-1$；双侧 $chi^2$ 拒绝域两端不对称。
  + #strong[成对数据]：作差后单样本 $t(n-1)$；不能把配对数据当独立两样本。
  + #strong[两样本方差齐性]：合并 $T_w$ 要求方差相等；方差不齐且小样本不能直接套；大样本可用近似 $U$。
  + #strong[$F$ 检验分位数]：双侧 $F$ 用 $f_(alpha\/2)$ 与 $f_(1-alpha\/2)$；$f_(1-alpha\/2)(n-1,m-1)=1\/f_(alpha\/2)(m-1,n-1)$。
  + #strong[假设方向]：不能看样本方差谁大就临时把双侧改成单侧；拒绝域方向由事先设定的 $H_1$ 决定。
]

== 复习路线建议

#block(fill: rgb("#F0F7F2"), stroke: 0.5pt + rgb("#B7D3C0"), inset: 1em, radius: 3pt)[
  #set par(first-line-indent: 0em)
  + #strong[第一轮（5 天）]：按本笔记目录通读七章，重点掌握定义、定理条件、常见分布表、三大抽样分布与假设检验框架；每节做完例题后遮住解答重做。
  + #strong[第二轮（4 天）]：只做“题型识别”——先判断属于古典 / 几何 / 条件 / 全概率 / 独立性 / 卷积 / 变换 / 协方差 / 极限定理 / 抽样分布 / 矩估计 / MLE / C-R / 区间估计 / 假设检验，再动手。
  + #strong[第三轮（3 天）]：刷课件例题与作业题，整理错题；特别关注“边缘 vs 联合”“不相关 vs 独立”“$z$ vs $t$”“C-R 下界与 UMVUE”“置信水平解释”“第一类 vs 第二类错误”六类高频错误。
  + #strong[第四轮（2 天）]：做模拟卷（前三章 + 后三章 + 假设检验），限时完成并对照评分要点；把公式速查中的公式闭卷默写一遍。
  + #strong[考前]：背常见分布表、抽样定理、区间估计总表、假设检验总表；闭卷复现：全概率、贝叶斯、卷积、二元正态条件、Chebyshev、CLT、三大分布构造、C-R、单 / 双总体区间、$Z/t/chi^2/F$ 检验。
]

#align(center)[
  #v(1em)
  #text(size: 9pt, fill: rgb("#7A8699"))[— 笔记完 —]
]
