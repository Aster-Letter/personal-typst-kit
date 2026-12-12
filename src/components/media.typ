#import "../foundation/context.typ": active-theme

#let render-image-source(source, width: 100%, alt: none) = {
  if type(source) == content {
    source
  } else if type(source) == path or type(source) == bytes {
    image(source, width: width, alt: alt)
  } else {
    assert(false, message: "image source must be path(...), bytes, or content; bare strings are not package-safe")
  }
}

#let caption-with-credit(caption, credit) = if credit == none {
  caption
} else {
  context {
    let theme = active-theme.get()
    assert(theme != none, message: "image credits require a personal-typst-kit profile")
    if caption != none { caption; linebreak() }
    text(size: theme.type-scale.small, fill: theme.colors.muted, credit)
  }
}

#let figure-image(source, caption: none, alt: none, width: 72%, credit: none) = {
  figure(
    render-image-source(source, width: width, alt: alt),
    kind: image,
    caption: caption-with-credit(caption, credit),
  )
}

#let grid-body(items, columns, gap) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "figure-grid must be used inside a personal-typst-kit profile")
  assert(type(items) == array and items.len() > 0, message: "figure-grid items must be a non-empty array")
  assert(type(columns) == int and columns > 0, message: "figure-grid columns must be a positive integer")
  let cells = ()
  for item in items {
    let normalized = if type(item) == dictionary { item } else { (source: item,) }
    assert(normalized.keys().contains("source"), message: "each figure-grid item requires source")
    let item-caption = normalized.at("caption", default: none)
    let item-alt = normalized.at("alt", default: none)
    let item-width = normalized.at("width", default: 100%)
    cells.push([
      #set par(first-line-indent: 0em)
      #align(center)[#render-image-source(normalized.source, width: item-width, alt: item-alt)]
      #if item-caption != none [
        #v(0.3em)
        #align(center)[#text(size: theme.type-scale.small, fill: theme.colors.muted)[#item-caption]]
      ]
    ])
  }
  if target() == "html" {
    cells.join([#v(0.6em)])
  } else {
    grid(columns: columns, gutter: gap, ..cells)
  }
}

#let figure-grid(items, caption: none, columns: 2, gap: 1em, credit: none) = figure(
  grid-body(items, columns, gap),
  kind: image,
  caption: caption-with-credit(caption, credit),
)
