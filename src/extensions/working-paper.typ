#import "../foundation/numbering.typ": source-number
#import "../foundation/context.typ": active-theme

#let align-content = align

#let statement-kind = "personal-typst-kit-working-paper-statement"
#let statement-counter = counter(figure.where(kind: statement-kind))
#let in-appendix = state("personal-typst-kit-in-appendix", false)
#let statement-state = state("personal-typst-kit-working-paper-statement-state", (
  section: none,
  local: 0,
  labels: (:),
))

#let statement-numbering(..numbers) = context {
  let values = numbers.pos()
  let global = values.last()
  // The target of a forward reference may be registered later in the document.
  statement-state.final().labels.at(str(global), default: numbering("1", global))
}

#let register-statement() = context {
  let global = statement-counter.get().first()
  let section-values = counter(heading).get()
  let index = if section-values.len() > 0 { section-values.first() } else { 0 }
  let section = if index == 0 { "" } else if in-appendix.get() {
    numbering("A", index)
  } else { str(index) }
  statement-state.update(previous => {
    let local = if previous.section == section { previous.local + 1 } else { 1 }
    let labels = previous.labels
    let prefix = if section == "" { "" } else { section + "." }
    labels.insert(str(global), prefix + str(local))
    (section: section, local: local, labels: labels)
  })
  statement-numbering(global)
}

#let statement(body, label, title: none, number: auto) = {
  let automatic = number == auto
  let fixed = if not automatic { source-number(number) }
  figure(
    // Fixed source labels must not step the section's automatic counter.
    kind: if automatic { statement-kind } else { "personal-typst-kit-original-statement" },
    supplement: label,
    numbering: if automatic { statement-numbering } else { (..args) => fixed },
    block(width: 100%, breakable: true, context {
      let theme = active-theme.get()
      assert(theme != none, message: "statements require a personal-typst-kit profile")
      let heading-color = theme.colors.at("heading", default: theme.colors.accent)
      set align(left)
      block(
        width: 100%,
        inset: (left: 0.8em),
        stroke: (left: theme.spacing.line-width + theme.colors.line),
      )[
        #set par(first-line-indent: 0em)
        #text(font: theme.fonts.heading, weight: "semibold", fill: heading-color)[
          #label #if automatic { register-statement() } else { fixed }
          #if title != none [（#title）]
        ]
        #h(0.65em)
        #body
      ]
    }),
  )
}

#let theorem(body, title: none, number: auto) = statement(body, [定理], title: title, number: number)
#let lemma(body, title: none, number: auto) = statement(body, [引理], title: title, number: number)
#let proposition(body, title: none, number: auto) = statement(body, [命题], title: title, number: number)
#let definition(body, title: none, number: auto) = statement(body, [定义], title: title, number: number)

#let proof(body, title: [证明], breakable: true) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "proof must be used inside a personal-typst-kit profile")
  assert(type(breakable) == bool, message: "proof breakable must be bool")
  block(width: 100%, above: theme.spacing.block-gap, below: theme.spacing.block-gap, breakable: breakable)[
    #set par(first-line-indent: 0em)
    #block(sticky: true, below: 0.8em)[
      #text(font: theme.fonts.heading, weight: "semibold")[#title]
    ]
    #body#h(1fr)#box[□]
  ]
}

#let remark(body, title: [注], breakable: true) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "remark must be used inside a personal-typst-kit profile")
  assert(type(breakable) == bool, message: "remark breakable must be bool")
  block(
    width: 100%,
    breakable: breakable,
    above: theme.spacing.block-gap,
    below: theme.spacing.block-gap,
    inset: (left: 0.8em),
    stroke: (left: theme.spacing.line-width + theme.colors.line),
  )[
    #set par(first-line-indent: 0em)
    #text(font: theme.fonts.heading, weight: "semibold")[#title：]
    #body
  ]
}

#let acknowledgements(body, title: [致谢], outlined: true) = {
  assert(type(outlined) == bool, message: "acknowledgements outlined must be bool")
  heading(numbering: none, outlined: outlined)[#title]
  body
}

#let paper-table(
  body,
  caption: none,
  note: none,
  align: auto,
  inset: none,
  header-fill: true,
  outlined: true,
  breakable: true,
) = {
  assert(type(header-fill) == bool, message: "paper-table header-fill must be bool")
  assert(type(outlined) == bool, message: "paper-table outlined must be bool")
  assert(type(breakable) == bool, message: "paper-table breakable must be bool")
  // Return a bare figure so a label on the call attaches to a referenceable element.
  figure(
    block(width: 100%, breakable: breakable, context {
      let theme = active-theme.get()
      assert(theme != none, message: "paper-table must be used inside a personal-typst-kit profile")
      let cell-inset = if inset == none {
        (
          x: theme.spacing.at("paper-table-inset-x", default: 0.7em),
          y: theme.spacing.at("paper-table-inset-y", default: 0.55em),
        )
      } else { inset }
      set par(first-line-indent: 0em)
      set table(align: align, inset: cell-inset, stroke: theme.spacing.line-width + theme.colors.line)
      show table.cell.where(y: 0): set text(font: theme.fonts.heading, weight: "semibold")
      let cells = if header-fill {
        show table.cell.where(y: 0): set table.cell(fill: theme.colors.surface)
        body
      } else { body }
      cells
      if note != none [
        #block(width: 100%, above: theme.spacing.at("paper-table-note-gap", default: 0.55em))[
          #set par(first-line-indent: 0em, justify: false)
          #align-content(left)[#text(size: theme.type-scale.small, fill: theme.colors.muted)[#note]]
        ]
      ]
    }),
    kind: table,
    caption: caption,
    outlined: outlined,
  )
}

#let appendix-numbering(..numbers) = {
  let values = numbers.pos()
  if values.len() == 1 {
    [附录 #numbering("A", values.first())]
  } else {
    [#numbering("A", values.first()).#numbering("1.1", ..values.slice(1))]
  }
}

#let force-pagebreak = pagebreak

#let appendices(
  body,
  pagebreak: true,
  numbering: appendix-numbering,
  outlined: true,
) = context {
  assert(type(pagebreak) == bool, message: "appendices pagebreak must be bool")
  assert(type(outlined) == bool, message: "appendices outlined must be bool")
  if pagebreak and target() == "paged" { force-pagebreak(weak: false) }
  counter(heading).update(0)
  set heading(numbering: numbering, outlined: outlined)
  in-appendix.update(true)
  body
  in-appendix.update(false)
}
