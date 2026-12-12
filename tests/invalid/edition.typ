// expect: handout options.edition must be one of
#import "../../lib.typ": handout
#show: handout.with(meta: (title: [版本]), options: (edition: "both"))
正文。
