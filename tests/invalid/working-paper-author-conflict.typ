// expect: working-paper meta.author and meta.authors cannot both be provided
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [作者冲突], author: [作者], authors: ((name: [作者]),)))
正文
