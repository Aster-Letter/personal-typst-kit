// expect: literary accepts author or authors, not both
#import "../../lib.typ": literary
#show: literary.with(meta: (title: [标题], author: [甲], authors: ([乙],)))
正文。
