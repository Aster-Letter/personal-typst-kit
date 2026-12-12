#import "@local/personal-typst-kit:0.3.0": working-paper, themes, theorem, source-equation, callout, literary, stanza, scene-break, epigraph
#show: working-paper.with(
  meta: (title: [本地包导入测试], authors: ((name: [示例作者]),)),
  theme: themes.academic,
  options: (front-matter: "inline"),
)
= Import
#theorem[本文件验证 0.3.0 的版本化导入与正式论文公共 API。]
#source-equation("3.2")[$x^2 >= 0$] <square>
#callout(title: [实数范围], number: auto)[参见 @square。]
