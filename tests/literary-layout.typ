#import "../lib.typ": literary, themes, epigraph, scene-break, stanza
#show: literary.with(
  meta: (
    title: [河岸尽头那间只在落潮以后开门的修表铺],
    subtitle: [渡口杂记],
    short-title: [渡口],
    authors: ([青山], [白石], [千帆]),
    date: [初冬],
  ),
  theme: themes.ink,
  options: (header: true, page-numbers: false),
)

#epigraph(source: [窗边的便笺])[三点以前，请来取表。]
= 上游
#for i in range(24) [流水记号#i。#parbreak()]
#scene-break(marker: [＊])
= 下游
#stanza([灯亮了], [水又漫上石阶。])
