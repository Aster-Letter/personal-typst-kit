// expect: paper options contains unknown key: unknown-setting
#import "../../lib.typ": paper
#show: paper.with(meta: (title: [非法配置]), options: (unknown-setting: true))
正文。
