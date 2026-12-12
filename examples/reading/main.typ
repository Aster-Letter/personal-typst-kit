#import "../../lib.typ": book, themes, theme-with, densities, theorem, proof, source-equation, figure-image, callout

#let palette = theme-with(
  themes.ink,
  colors: (heading: rgb("#1e3e56"), accent: rgb("#226985"), accent-soft: rgb("#eef6f9")),
  spacing: densities.relaxed + (first-line-indent: 0pt, paragraph-gap: 1em),
  type-scale: (body: 12pt, small: 9.5pt, callout: 11.5pt),
)

#show: book.with(
  meta: (title: [函数逼近与误差估计], short-title: [函数逼近], subtitle: [第三章　线性插值]),
  theme: palette,
  options: (cover: false, toc: false, numbering: false, draft-mode: "error", chapter-label: none),
)

#let plot = box(width: 288pt, height: 160pt)[
  #set text(size: 9pt)
  #let at(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt, body)
  #let segment(a, b, pen) = place(top + left, line(start: a, end: b, stroke: pen))
  #let axis = 0.75pt + rgb("#84909b")
  #let blue = palette.colors.accent
  #let amber = rgb("#ae5824")
  #let curve(t) = ((36 + 100 * t) * 1pt, (139 - 30 * t * t) * 1pt)
  #segment((22pt, 139pt), (260pt, 139pt), axis)
  #segment((36pt, 7pt), (36pt, 145pt), axis)
  #segment((36pt, 139pt), (236pt, 19pt), 1.4pt + amber)
  #for n in range(80) {
    segment(curve(n / 40), curve((n + 1) / 40), 1.55pt + blue)
  }
  #segment((136pt, 79pt), (136pt, 109pt), 1.5pt + palette.colors.heading)
  #segment((136pt, 109pt), (136pt, 139pt), (paint: blue, thickness: 0.6pt, dash: "dashed"))
  #segment((236pt, 19pt), (236pt, 139pt), (paint: blue, thickness: 0.6pt, dash: "dashed"))
  #for (x, y) in ((36,139),(236,19),(136,79),(136,109)) {
    at(x - 2, y - 2, circle(radius: 2pt, fill: palette.colors.heading))
  }
  #at(25,144,[0])
  #at(133,144,[1])
  #at(233,144,[2])
  #at(264,136,$x$)
  #at(22,3,$y$)
  #at(100,69,text(fill: amber)[$L(x)$])
  #at(180,96,text(fill: blue)[$x^2$])
  #at(140,88,[误差])
]

= 弦线比抛物线高多少？

只知道区间两端的函数值时，可以把两个端点连成直线，用直线的高度估计区间内的函数值。对于 $f(x)=x^2$，这种估计最多会偏高多少？

#let illustration = context if target() == "html" { html.frame(plot) } else { plot }
#figure-image(illustration, caption: [区间 $[0,2]$ 上的线性插值], credit: [图中按 $L(x)=2x$ 与 $f(x)=x^2$ 绘制，横纵轴的单位长度不同。]) <chord>

#theorem(number: "3.4", title: [二次函数的插值误差])[
  设 $a < b$，直线 $L$ 经过 $(a,a^2)$ 和 $(b,b^2)$。在区间 $[a,b]$ 上，竖直距离 $L(x)-x^2$ 的最大值为 $(b-a)^2 / 4$，且只在区间中点取得。
] <bound>

#proof[
  弦线的斜率为 $(b^2-a^2)/(b-a)=a+b$，所以 $L(x)=(a+b)x-a b$。把差值因式分解，再配成平方，得到
  #source-equation("3.7")[$L(x)-x^2 = (x-a)(b-x) = (b-a)^2 / 4 - (x-(a+b)/2)^2.$] <error>
  两个因子在区间内都非负。最后的平方项只在 $x=(a+b)/2$ 时为零，所以此时差值最大。
]

#callout(number: "3.4.1", title: [缩短区间], breakable: false)[
  @chord 中两个端点的横坐标相差 2，最大误差为 1。把区间等分成两段，各自作弦线。每段的长度为 1，所以由 @bound 可知，每段的最大误差都降到 $1/4$。
] <halving>

*练习*　结合 @error 与 @halving，求把 $[0,2]$ 等分成 $n$ 段后的最大误差。
