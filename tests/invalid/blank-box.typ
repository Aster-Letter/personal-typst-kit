// expect: response-area boxed must be bool
#import "../../lib.typ": handout, response-area
#show: handout.with(meta: (title: [作答区]))
#response-area(boxed: 1)
