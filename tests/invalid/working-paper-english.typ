// expect: working-paper meta.english.abstract must not be none
#import "../../lib.typ": working-paper
#show: working-paper.with(meta: (title: [残缺英文块], english: (title: [English only],)))
正文
