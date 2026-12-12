// expect: working-paper options.front-matter-density must be one of
#import "../../lib.typ": working-paper
#show: working-paper.with(
  meta: (title: [非法 front matter 密度]),
  options: (front-matter-density: "wide"),
)
正文
