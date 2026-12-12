#import "../themes/themes.typ": themes
#import "../foundation/config.typ": normalize-meta, normalize-options, validate-choice, metadata-string
#import "../foundation/base.typ": base-style, render-outline, page-header, page-footer, draft-background, render-bibliography
#import "common.typ": running-title

#let bylines(meta) = {
  assert(meta.author == none or meta.authors == none, message: "literary accepts author or authors, not both")
  let values = if meta.authors != none {
    meta.authors
  } else if meta.author != none { (meta.author,) } else { () }
  assert(type(values) == array, message: "literary authors must be an array")
  for name in values {
    assert(type(name) in (str, content), message: "literary author names must be strings or content")
  }
  values
}

#let opening(meta, names, theme, style) = context {
  let centered = style == "centered"
  let byline = names.join([　])
  if target() == "html" {
    html.elem("h1", meta.title)
    if meta.subtitle != none { html.elem("p", meta.subtitle) }
    if names.len() > 0 { html.elem("p", byline) }
  } else {
    let scale = theme.type-scale
    let spacing = theme.spacing
    let accent = theme.colors.accent
    let headline = text(
      font: theme.fonts.heading,
      size: scale.title,
      weight: if centered { "semibold" } else { "bold" },
      fill: theme.colors.at("heading", default: theme.colors.text),
      tracking: spacing.at("literary-title-tracking", default: 0.055em),
      meta.title,
    )
    let signature = text(
      size: scale.small,
      fill: accent,
      tracking: spacing.at("literary-byline-tracking", default: 0.15em),
      byline,
    )
    block(
      width: 100%, above: 0pt,
      below: spacing.at("literary-title-gap", default: 2.1em),
      sticky: true, breakable: false,
    )[
      #set par(first-line-indent: 0pt, justify: false, spacing: 0pt, leading: 0.75em)
      #if centered [
        #set align(center)
        #v(0.8em)
        #headline
        #if meta.subtitle != none [#v(0.9em)#text(size: scale.subtitle, fill: theme.colors.muted, meta.subtitle)]
        #if names.len() > 0 [#v(1.35em)#signature]
      ] else [
        #line(length: 100%, stroke: spacing.line-width + accent)
        #v(1.25em)
        #layout(size => {
          // Keep the author on the title baseline only when both fit at natural width.
          let separate = names.len() > 0 and (
            measure(headline).width + measure(signature).width + 1.5 * text.size > size.width
          )
          if names.len() == 0 or separate { headline } else { [#headline#h(1fr)#signature] }
          if meta.subtitle != none [#v(0.9em)#text(size: scale.subtitle, fill: theme.colors.muted, meta.subtitle)]
          if separate { block(width: 100%, above: 0.95em, below: 0pt, align(right, signature)) }
        })
      ]
    ]
  }
}

#let literary(meta: (:), theme: themes.literary, options: (:), body) = context {
  let meta = normalize-meta(meta)
  let names = bylines(meta)
  let opts = normalize-options("literary", (
    paper: "a5",
    margin: (x: 21mm, y: 19mm),
    title-style: "journal",
    header: false,
    page-numbers: true,
    toc: false,
    draft-mode: "hide",
  ), options)
  validate-choice("literary options.title-style", opts.title-style, ("journal", "centered"))
  assert(type(opts.header) == bool, message: "literary options.header must be bool")
  assert(type(opts.page-numbers) == bool, message: "literary options.page-numbers must be bool")
  set document(title: meta.title, author: names.map(metadata-string))
  let contents = [
    #if opts.cover { opening(meta, names, theme, opts.title-style) }
    #if opts.toc { render-outline(theme, depth: opts.toc-depth) }
    #body
    #if meta.date != none [
      #block(width: 100%, above: 1.6em)[
        #set par(first-line-indent: 0pt)
        #set align(right)
        #text(size: theme.type-scale.small, fill: theme.colors.muted, meta.date)
      ]
    ]
    #render-bibliography(opts.bibliography)
  ]
  base-style(
    theme: theme,
    numbering: if opts.numbering == none { false } else { opts.numbering },
    draft-mode: opts.draft-mode,
  )[
    #let indent = theme.spacing.at("first-line-indent", default: 2em)
    #set par(first-line-indent: if type(indent) == dictionary { indent } else { (amount: indent, all: true) })
    #if target() == "paged" [
      #set page(
        paper: opts.paper, margin: opts.margin,
        header: if opts.header { page-header(theme, left: running-title(meta)) },
        footer: if opts.page-numbers { page-footer(theme) },
        background: draft-background(theme, opts.draft-mode),
      )
      #contents
    ] else [#contents]
  ]
}
