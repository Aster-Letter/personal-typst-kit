#import "../lib.typ": handout, themes, theme-with
#let links(enabled) = handout(
  meta: (title: [链接样式]),
  theme: theme-with(themes.blue, styles: (link-underline: enabled)),
  options: (cover: false, header: false, draft-mode: "hide"),
)[#link("https://example.org")[Example]]
#links(true)
#context if target() == "paged" { pagebreak(weak: true) }
#links(false)
