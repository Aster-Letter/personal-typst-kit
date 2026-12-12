#import "../../lib.typ": handout, themes, theme-with, exercise, response-area, teacher-only, student-only

#let palette = theme-with(
  themes.teal,
  type-scale: (handout-compact-title: 22pt, handout-compact-subtitle: 10.5pt, body: 11.5pt, callout: 11pt),
  spacing: (first-line-indent: 0pt, exercise-gap: 1.35em, response-row-height: 1.5em),
)

// The grid is shared. Only the solution overlay depends on the edition.
#let drawing = box(width: 226pt, height: 178pt)[
  #set text(size: 9pt)
  #let at(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt, body)
  #let segment(a, b, pen) = place(top + left, line(start: a, end: b, stroke: pen))
  #let dot(x, y, color) = at(x - 2.4, y - 2.4, circle(radius: 2.4pt, fill: color))
  #let fine = 0.45pt + rgb("#dfe8e9")
  #let strong = 0.85pt + rgb("#6c8389")
  #let accent = palette.colors.accent
  #for i in range(9) {
    let x = (18 + i * 23) * 1pt
    segment((x, 14pt), (x, 164pt), fine)
  }
  #for i in range(7) {
    let y = (20 + i * 23) * 1pt
    segment((12pt, y), (212pt, y), fine)
  }
  #segment((9pt, 112pt), (216pt, 112pt), strong)
  #segment((18pt, 8pt), (18pt, 167pt), strong)
  #at(216, 108, $x$)
  #at(7, 2, $y$)
  #at(7, 117, $O$)
  #at(62, 117, [2])
  #at(8, 85, [1])
  #dot(41, 66, accent)
  #dot(179, 20, accent)
  #at(48, 55, $A(1, 2)$)
  #at(142, 4, $B(7, 4)$)
  #teacher-only[
    #let pen = 1.15pt + accent
    #segment((41pt, 66pt), (87pt, 112pt), pen)
    #segment((87pt, 112pt), (179pt, 20pt), pen)
    #segment((41pt, 158pt), (87pt, 112pt), (paint: accent, thickness: 1pt, dash: "dashed"))
    #segment((41pt, 66pt), (41pt, 158pt), (paint: accent, thickness: 0.6pt, dash: "dotted"))
    #dot(87, 112, accent)
    #dot(41, 158, accent)
    #at(92, 117, $P$)
    #at(48, 155, $A'(1, -2)$)
  ]
]

#let lesson(edition: "student") = {
  let teacher = edition == "teacher"
  show: handout.with(
    meta: (
      title: [折线路径的最小值],
      short-title: if teacher { [教师版] } else { [学生版] },
      course: [平面几何　/　04],
      subtitle: [把折线拉直之后，怎样确定转折点？],
    ),
    theme: palette,
    options: (edition: edition, draft-mode: "error", title-style: "compact", numbering: false),
  )
  [
    #let introduction = [
      #text(font: palette.fonts.heading, weight: "bold", size: 14pt, fill: palette.colors.heading)[从图上找一条路]

      从 $A$ 出发，先到 $x$ 轴上的一点 $P$，再到 $B$。移动 $P$ 时，两段路的长度都会改变。

      在图上标出你认为最合适的 $P$。每个小方格的边长为 1。
    ]
    #context if target() == "html" {
      introduction
      html.frame(drawing)
    } else {
      grid(columns: (1fr, 226pt), gutter: 12pt, align: horizon, introduction, drawing)
    }

    #exercise(
      title: [01　确定转折点], breakable: false,
      response: response-area(boxed: false, rows: 7),
      answer: [
        把 $A$ 关于 $x$ 轴反射到 $A'(1,-2)$。因为 $P A = P A'$，所以
        $ A P + P B = A' P + P B >= A' B = 6 sqrt(2). $
        当 $P$ 在线段 $A' B$ 上时等号成立。直线 $A' B$ 的方程是 $y=x-3$，所以 $P=(3,0)$。
      ],
    )[
      已知 $A(1,2)$、$B(7,4)$。求 $A P + P B$ 的最小值和此时 $P$ 的坐标，并说明为什么这个点能使路程最短。
    ]

    #exercise(
      title: [02　改变两点的高度], breakable: false,
      response: response-area(boxed: false, rows: 6),
      answer: [
        反射后得到 $C'(2,-3)$。线段 $C'D$ 从纵坐标 $-3$ 上升到 $1$，到达 $x$ 轴时走过全程的 $3/4$。此时横坐标为 $2 + (10-2) times 3/4 = 8$，所以转折点是 $(8,0)$。最短路程为 $sqrt(8^2+4^2)=4 sqrt(5)$。
      ],
    )[
      现在改从 $C(2,3)$ 出发，经过 $x$ 轴到达 $D(10,1)$。求新的转折点和最短路程。
    ]

    #student-only[*自检*　把求出的坐标代回两段距离，看看它们的和是否等于你算出的最小值。]
    #teacher-only[*课堂追问*　若两点离 $x$ 轴一样远，转折点的横坐标与两点的横坐标有什么关系？]
  ]
}
