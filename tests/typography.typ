#import "../lib.typ": manual, themes, theme-with, cn-footnote
#let custom = theme-with(
  themes.ink,
  spacing: (first-line-indent: 0em, prose-tracking: 0.02em, code-tracking: 0pt),
  type-scale: (footnote: 8.5pt),
)
#show: manual.with(
  meta: (title: [排版参数]),
  theme: custom,
  options: (cover: false, toc: false, numbering: false, draft-mode: "hide"),
)
= 自编标题
#context {
  assert(heading.numbering == none)
  assert(text.tracking == 0.02em)
}
#show raw: it => context {
  assert(text.tracking == 0pt)
  it
}
正文包含 `code` 和脚注。#cn-footnote[脚注字号]
