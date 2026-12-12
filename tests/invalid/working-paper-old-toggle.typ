// expect: working-paper options contains unknown key: cover
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [重复配置源]), options: (cover: false))
正文
