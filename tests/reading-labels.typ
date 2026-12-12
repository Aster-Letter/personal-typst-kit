#import "../lib.typ": book, theorem, lemma, definition, callout, figure-grid, source-equation, themes
#show: book.with(
  meta: (title: [原编号与自动编号]),
  theme: themes.ink,
  options: (cover: false, toc: false, draft-mode: "error", header: false),
)
= 例题
提前参见 @custom、@auto-b、@note-a、@note-b、@note-c、@formula 和 @pair。
#definition[示例定义。] <auto-a>
#theorem(number: "5.3")[指定编号。] <custom>
#lemma[示例引理。] <auto-b>
#source-equation("7.1")[$a+b=c$] <formula>
#callout(number: auto, title: [开头])[第一条。] <note-a>
#callout(number: "2.1", title: [原编号], breakable: false)[第二条。] <note-b>
#callout(number: auto)[第三条。] <note-c>
#figure-grid(([甲], [乙]), caption: [两列示意], credit: [示意图来源]) <pair>
再次参见 @custom 和 @auto-b。
