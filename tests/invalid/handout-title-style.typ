// expect: handout options.title-style must be one of
#import "../../lib.typ": handout
#show: handout.with(meta: (title: [非法讲义题头样式]), options: (title-style: "poster"))
正文。
