#import "../lib.typ": handout, themes, theme-with, callout
#let theme = theme-with(themes.blue, type-scale: (title: 23pt, subtitle: 14pt))
#show: handout.with(
  meta: (title: [跨学科阅读与写作练习], short-title: [写作练习], subtitle: [进阶]),
  theme: theme,
  options: (title-style: "compact", draft-mode: "hide"),
)
数学符号 $P("甲" bar.v R)$ 和中文下标 $X_("常数")$。
#context if target() == "paged" [
  #pagebreak()
  #block(height: 670pt)[正文]
]
#callout(title: [注记标题])[这一行与标题同页。]
