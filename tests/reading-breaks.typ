#import "../lib.typ": handout, exercise, response-area, proof, callout
#show: handout.with(meta: (title: [分页测试]), options: (draft-mode: "hide", cover: false, header: false))
#context if target() == "paged" { block(height: 625pt)[正文] }
#exercise(
  breakable: false, response: response-area(rows: 5, label: [写出步骤]),
)[短题题干]
#callout(number: auto, title: [长注记])[
  #for n in range(80) [注记段落 #n。#parbreak()]
]
#proof[
  #for n in range(80) [证明段落 #n。#parbreak()]
]
