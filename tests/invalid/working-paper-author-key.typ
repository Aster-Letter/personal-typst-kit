// expect: working-paper meta.authors.at(0) contains unknown key: orcid
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [未知作者键], authors: ((name: [作者], orcid: "0000"),)))
正文
