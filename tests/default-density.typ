#import "../lib.typ": paper, working-paper, book, manual, handout, literary, themes, densities, theme-with, callout

#let profile = sys.inputs.at("profile", default: "handout")
#let density = sys.inputs.at("density", default: "default")
#let constructors = (paper: paper, working-paper: working-paper, book: book, manual: manual, handout: handout, literary: literary)
#assert(constructors.keys().contains(profile), message: "unknown density fixture profile")
#assert(("default", "normal", "compact", "custom").contains(density), message: "unknown density fixture mode")

#for theme in themes.values() {
  assert(theme.spacing.leading == 0.82em, message: "built-in themes must default to relaxed leading")
  assert(theme.spacing.paragraph-gap == 1.12em, message: "built-in themes must separate paragraphs with 1.12em")
}

#let expected = if density == "default" {
  (leading: 0.82em, paragraph-gap: 1.12em)
} else if density == "custom" {
  (leading: 0.69em, paragraph-gap: 0.91em)
} else {
  densities.at(density)
}
#let options = if profile == "working-paper" {
  (front-matter: "inline", draft-mode: "hide")
} else {
  (cover: false, toc: false, draft-mode: "hide")
}
#let document-profile = constructors.at(profile)
#let configured = if density == "default" {
  // Omit theme to check the profile's actual default, not a test-selected theme.
  document-profile.with(meta: (title: [默认正文节奏],), options: options)
} else {
  document-profile.with(
    meta: (title: [显式正文密度],),
    theme: theme-with(themes.blue, spacing: expected),
    options: options,
  )
}
#show: configured

= 阅读节奏

#context {
  assert(par.leading == expected.leading, message: profile + " must respect the selected leading")
  assert(par.spacing == expected.paragraph-gap, message: profile + " must respect the selected paragraph gap")
  if target() == "paged" {
    metadata((profile: profile, density: density, leading: repr(par.leading), paragraph-gap: repr(par.spacing), page: here().page()))
  }
}

公式中的中文标签 $P("甲" bar.v R)$ 与下标 $x_("常数")$。

这份中性样张用于观察正文段落、分级标题、公式与注记之间的节奏。文档可以保持连续阅读，也应让相邻说明单元容易辨认。

第二段与上一段表达不同的说明职责。默认宽松排版增加段落之间的留白；需要较高信息密度时，调用方仍可显式选择其他密度。

== 公式与列表

下面的块级公式与正文保留独立的上下间隔：

$ sum_(k=1)^n k = n(n+1)/2. $

公式后的段落回到正文节奏。列表条目则使用列表间距，保持内容之间的联系。

- 主题负责视觉 token。
- profile 负责文档结构。
- 调用方决定内容与显式覆盖。

#callout(kind: "note", title: [局部说明])[
  染色注记继承主题的正文行距和段距。

  第二段用于检查注记内部的段落分隔。
]
