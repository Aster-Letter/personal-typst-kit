// expect: working-paper meta.extra-lines must be an array
#import "../../lib.typ": working-paper
#show: working-paper.with(
  meta: (title: [非法额外信息], extra-lines: [应为数组]),
)
正文
