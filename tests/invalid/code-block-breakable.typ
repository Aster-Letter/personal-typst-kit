// expect: code-block breakable must be auto or bool
#import "../../lib.typ": working-paper, code-block
#show: working-paper.with(meta: (title: [非法代码分页]), options: (front-matter: "inline"))
#code-block(breakable: "sometimes")[正文]
