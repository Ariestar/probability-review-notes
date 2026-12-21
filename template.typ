// 公共样式与组件
// ---------- 颜色 ----------
#let navy = rgb("#1F3864")
#let blue = rgb("#2E5C8A")
#let purple = rgb("#5B3A8E")
#let green = rgb("#2F6B4F")
#let red = rgb("#A33A2E")
#let amber = rgb("#8A5A00")

// ---------- 提示框 ----------
#let defn(title, body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + blue), fill: rgb("#EDF3FA"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#text(fill: navy, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[定义｜#title]#h(0.5em)#body]

#let thm(title, body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + purple), fill: rgb("#F4F0FA"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#text(fill: purple, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[定理｜#title]#h(0.5em)#body]

#let example(title, body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + green), fill: rgb("#F0F7F2"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#text(fill: green, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[例｜#title]#h(0.5em)#body]

#let note(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + amber), fill: rgb("#FBF6EC"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: amber, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[注｜#title]#h(0.5em)#body]

#let warn(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + red), fill: rgb("#FBF0EE"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: red, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[易错｜#title]#h(0.5em)#body]

#let insight(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + rgb("#1F6F6B")), fill: rgb("#EEF8F6"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: rgb("#1F6F6B"), weight: "bold", font: ("Microsoft YaHei", "SimHei"))[理解｜#title]#h(0.5em)#body]

#let method(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + navy), fill: rgb("#EDF3FA"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: navy, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[方法｜#title]#h(0.5em)#body]

#let extend(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + purple), fill: rgb("#F6F1FB"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: purple, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[扩展｜#title]#h(0.5em)#body]

#let exam(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (2pt + red), fill: rgb("#FDF3F0"),
  inset: (x: 0.9em, y: 0.6em), radius: 3pt,
)[#text(fill: red, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[重点｜#title]#h(0.5em)#body]

#let lvl(s) = box(
  fill: rgb("#FDE9D9"), inset: (x: 0.5em, y: 0.15em), radius: 2pt,
  text(size: 8.5pt, fill: red, weight: "bold")[#s],
)

#let tag(t) = box(
  fill: rgb("#FDE9D9"), inset: (x: 0.45em, y: 0.12em), radius: 2pt,
  text(size: 8.5pt, fill: red, weight: "bold")[#t],
)

#let keyeq(body) = block(
  width: 100%, above: 0.55em, below: 0.55em, inset: (x: 0.8em, y: 0.45em),
  fill: rgb("#F7F9FC"), stroke: (top: 0.4pt + rgb("#C9D3E0"), bottom: 0.4pt + rgb("#C9D3E0")),
)[#body]
#let hl(body) = highlight(fill: rgb("#FFE066"), extent: 2pt, body)
#let key(body) = text(fill: rgb("#C00000"), weight: "bold")[#body]
#let ul(body) = underline(stroke: 1pt + rgb("#C00000"), body)

// ---------- 复习导航组件 ----------
#let chguide(core, chain, exam, pre, one) = block(
  width: 100%, breakable: true, above: 0.35em, below: 0.75em,
  fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy),
  inset: (x: 0.85em, y: 0.48em), radius: (right: 3pt),
)[
  #set par(first-line-indent: 0em, leading: 0.62em, spacing: 0.35em)
  #set text(size: 8.8pt)
  #text(weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[本章导航] #h(0.6em)
  #text(weight: "bold", fill: navy)[核心问题｜]#core #linebreak()
  #text(weight: "bold", fill: navy)[因果链｜]#chain #linebreak()
  #text(weight: "bold", fill: navy)[考试映射｜]#exam #linebreak()
  #text(weight: "bold", fill: navy)[前置知识｜]#pre #linebreak()
  #text(weight: "bold", fill: green)[一句话｜]#one
]

#let selfcheck(body) = block(
  width: 100%, breakable: true, above: 0.5em, below: 0.25em,
  fill: rgb("#F2F9F4"), stroke: (left: 3pt + green),
  inset: (x: 0.85em, y: 0.35em), radius: (right: 3pt),
)[
  #set par(first-line-indent: 0em, leading: 0.52em, spacing: 0.24em)
  #set text(size: 8.7pt)
  #text(weight: "bold", fill: green, font: ("Microsoft YaHei", "SimHei"))[闭卷自测｜5 题] #h(0.5em) #text(size: 8.4pt, fill: rgb("#5A6B7A"))[答案与提示见《习题精讲》对应章]
  #body
]
