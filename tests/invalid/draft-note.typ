// expect: draft content remains
#import "../../lib.typ": handout, draft-note
#show: handout.with(meta: (title: [检查]), options: (draft-mode: "error"))
#draft-note[待审阅]
