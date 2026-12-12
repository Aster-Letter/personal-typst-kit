#import "../components/callouts.typ": callout
#import "../foundation/context.typ": active-theme, active-edition

#let learning-objectives(..items) = {
  let values = items.pos()
  assert(values.len() > 0, message: "learning-objectives requires at least one item")
  callout(kind: "tip", title: [学习目标])[
    #list(..values)
  ]
}

#let definition-box(term, body) = callout(kind: "note", title: [定义：#term])[#body]

#let teacher-only(body) = context if active-edition.get() == "teacher" { body }
#let student-only(body) = context if active-edition.get() == "student" { body }

#let question(body, kind, title, breakable, response, answer) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "questions require a personal-typst-kit profile")
  assert(type(breakable) == bool, message: "question breakable must be bool")
  let gap = theme.spacing.at("exercise-gap", default: 1em)
  // Keep the prompt and its writing space together for short questions.
  // A long answer is independent of the prompt's pagination policy.
  block(width: 100%, above: gap, below: gap, breakable: breakable)[
    #callout(kind: kind, title: title, breakable: breakable)[#body]
    #if response != none and active-edition.get() == "student" { response }
  ]
  if answer != none and active-edition.get() == "teacher" {
    callout(kind: "note", title: [参考解答], answer)
  }
}

#let worked-example(body, title: [例题], breakable: true, response: none, answer: none) = {
  question(body, "tip", title, breakable, response, answer)
}

#let exercise(body, title: [练习], points: none, breakable: true, response: none, answer: none) = {
  let heading = [#title#if points != none [（#points 分）]]
  question(body, "warning", heading, breakable, response, answer)
}

#let lesson-summary(..items) = {
  let values = items.pos()
  assert(values.len() > 0, message: "lesson-summary requires at least one item")
  callout(kind: "note", title: [本节小结])[
    #list(..values)
  ]
}

#let response-area(
  rows: 5,
  label: auto,
  boxed: true,
  ruled: false,
) = context {
  let theme = active-theme.get()
  assert(theme != none, message: "response-area must be used inside a personal-typst-kit profile")
  assert(type(rows) == int and rows >= 1, message: "response-area rows must be a positive integer")
  assert(type(ruled) == bool, message: "response-area ruled must be bool")

  assert(type(boxed) == bool, message: "response-area boxed must be bool")
  let row-height = theme.spacing.at("response-row-height", default: 1.35em)
  let label = if label == auto { if boxed { [作答区] } } else { label }
  block(
    width: 100%,
    inset: if boxed { (x: 0.8em, y: 0.55em) } else { 0pt },
    stroke: if boxed { theme.spacing.line-width + theme.colors.line } else { none },
    radius: theme.spacing.radius,
  )[
    #set par(first-line-indent: 0em)
    #if label != none [
      #text(size: theme.type-scale.small, fill: theme.colors.muted)[#label]
      #v(0.55em)
    ]
    #if ruled [
      #for _ in range(rows) [
        #line(length: 100%, stroke: 0.5pt + theme.colors.line)
        #v(row-height * 0.85)
      ]
    ] else [
      #v(rows * row-height)
    ]
  ]
}
