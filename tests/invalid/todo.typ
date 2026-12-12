// expect: TODO remains
#import "../../lib.typ": paper, todo
#show: paper.with(meta: (title: [检查]), options: (draft-mode: "error"))
#todo[待处理]
