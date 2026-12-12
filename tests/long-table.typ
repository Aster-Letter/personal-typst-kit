#import "../lib.typ": working-paper, paper-table
#show: working-paper.with(meta: (title: [分页表格]), options: (front-matter: "inline"))
#paper-table(caption: [数据清单], note: [表尾注释])[
  #table(columns: 2, table.header([标号], [内容]),
    ..range(1, 90).map(n => ("R" + str(n) + "Z", [示例])).flatten())
] <long>
参见 @long 。
