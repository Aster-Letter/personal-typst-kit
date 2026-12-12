#import "../lib.typ": handout, teacher-only, student-only, worked-example, response-area
#let sheet = handout.with(meta: (title: [双版试题]), options: (draft-mode: "hide", header: false))
#handout(meta: (title: [讲评]), options: (edition: "teacher", draft-mode: "hide", header: false))[
  #teacher-only[教师提示]
  #student-only[错误分支甲]
  #worked-example(answer: [例题解答], response: [错误分支乙])[第一道题]
]
#sheet[
  #teacher-only[错误分支丙]
  #student-only[独立练习]
  #worked-example(answer: [错误分支丁], response: response-area(rows: 2, boxed: false))[第二道题]
]
