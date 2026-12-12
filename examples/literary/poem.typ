#import "../../lib.typ": literary, stanza, epigraph, themes, theme-with

#show: literary.with(
  meta: (title: [收篙], author: [南枝], date: [白露，江上]),
  theme: theme-with(themes.literary, spacing: (verse-leading: 1.18em, stanza-gap: 2.25em)),
  options: (title-style: "centered", page-numbers: false),
)

#epigraph[写给渡口最后一班船]

#stanza(
  [你把竹篙从水里拔出来],
  [天就漏了一小会儿],
  [一滴，一滴],
  [落在我新刷的白球鞋上],
  indent: 4em,
)

#stanza(
  [岸上有人喊我的小名],
  [我偏不应],
  [等船头轻轻撞一下石阶],
  [好让那个人再喊一遍],
  indent: 4em,
)

#stanza(
  [后来桥通了],
  [我每次走到江心],
  [总要低头看一眼鞋面],
  indent: 4em,
)
