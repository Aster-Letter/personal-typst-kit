// expect: working-paper meta.authors.at(0).name must not be none
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [缺少姓名], authors: ((affiliation: [机构]),)))
正文
