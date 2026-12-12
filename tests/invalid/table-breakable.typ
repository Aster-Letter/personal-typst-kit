// expect: paper-table breakable must be bool
#import "../../lib.typ": working-paper, paper-table
#show: working-paper.with(meta: (title: [检查]))
#paper-table(breakable: "no")[#table([示例])]
