#import "../lib.typ": handout, theme-with, themes
#for style in ("compact", "panel") {
  for gap in (0.4em, 2.2em) {
    handout(
      meta: (title: [长短之间], subtitle: [一行副标题]),
      options: (title-style: style, draft-mode: "hide", header: false),
      theme: theme-with(themes.warm, spacing: (paragraph-gap: gap)),
    )[检查正文。]
  }
}
