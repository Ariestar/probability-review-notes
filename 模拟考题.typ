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

#align(center)[
  #v(1cm)
  #text(size: 24pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[前三章模拟考题]
  #v(0.6em)
  #text(size: 12pt, fill: blue)[A / B 两卷 · 附答案与评分要点]
  #v(0.4em)
  #text(size: 9.5pt, fill: rgb("#7A8699"))[wolllf · https://github.com/Ariestar]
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
