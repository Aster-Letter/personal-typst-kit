#import "../lib.typ": working-paper, definition, lemma, theorem, appendices
#show: working-paper.with(
  meta: (title: [交叉引用], author: [*示例*#text(fill: red)[作者]], keywords: ([*分类*], [文献])),
  options: (front-matter: "inline"),
)
= 基础
提前参见 @later 和 @extra 。
#definition[定义。] <first>
= 应用
#lemma[结论。] <later>
再次参见 @later 和 @first 。
#appendices(pagebreak: false)[
  = 补充
  #theorem[补充结论。] <extra>
]
附录参见 @extra 。
