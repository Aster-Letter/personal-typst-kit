// expect: working-paper meta.authors must be an array
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [非法作者类型], authors: [作者]))
正文
