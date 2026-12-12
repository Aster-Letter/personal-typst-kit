// expect: working-paper options.front-matter must be one of
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [非法布局]), options: (front-matter: "cover"))
正文
