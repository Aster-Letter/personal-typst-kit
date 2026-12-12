// expect: image source must be path(...), bytes, or content
#import "../../lib.typ": handout, figure-image
#show: handout.with(meta: (title: [非法图片路径]), options: (draft-mode: "hide"))
#figure-image("assets/example.png")
