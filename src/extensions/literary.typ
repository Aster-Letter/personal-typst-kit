#import "../foundation/context.typ": active-theme

#let scene-break(marker: auto) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "scene-break requires a document profile")
  let gap = theme.spacing.at("scene-gap", default: 1.38em)
  block(width: 100%, above: gap, below: gap, sticky: true, breakable: false)[
    #set par(first-line-indent: 0pt, justify: false)
    #set text(fill: theme.colors.accent)
    #set align(center)
    #if marker != auto { marker } else if target() == "html" { [·　·　·] } else {
      for i in range(3) {
        if i > 0 { h(0.72em) }
        box(circle(radius: 0.11em, fill: theme.colors.accent))
      }
    }
  ]
}

#let epigraph(body, source: none) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "epigraph requires a document profile")
  block(width: 100%, above: 1em, below: 1.8em, inset: (left: 18%), breakable: false)[
    #set align(right)
    #set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
    #set text(size: theme.type-scale.small, fill: theme.colors.muted)
    #body
    #if source != none [#linebreak()——#source]
  ]
}

#let stanza(indent: 0pt, breakable: false, ..lines) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "stanza requires a document profile")
  assert(type(breakable) == bool, message: "stanza breakable must be bool")
  assert(lines.named().len() == 0 and lines.pos().len() > 0, message: "stanza requires at least one line")
  let gap = theme.spacing.at("stanza-gap", default: 1.55em)
  block(width: 100%, above: gap, below: gap, breakable: breakable, inset: (left: indent))[
    #set par(first-line-indent: 0pt, justify: false, leading: theme.spacing.at("verse-leading", default: 0.96em))
    #lines.pos().join(linebreak())
  ]
}
