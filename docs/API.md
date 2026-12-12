# 公共 API

所有稳定能力从 `lib.typ` 或 `@local/personal-typst-kit:0.3.0` 选择性导入。不要直接导入 `src/`。

## Profiles

- `paper(meta:, theme:, options:)[body]`
- `working-paper(meta:, theme:, options:)[body]`
- `book(meta:, theme:, options:)[body]`
- `literary(meta:, theme:, options:)[body]`
- `manual(meta:, theme:, options:)[body]`
- `handout(meta:, theme:, options:)[body]`

`meta.title` 必填。公共 `meta` 可包含 `subtitle`、`author`、`date`、`organization`、`version`、`status`、`abstract`、`keywords`、`course`、`extra-lines`、`audience` 和 `short-title`。

`handout` 的 `options.title-style` 接受 `"panel" | "compact"`。默认 `"panel"` 使用带强调色底的标题卡片；`"compact"` 使用左对齐标题、可选副标题和分隔线，适合需要在标题后自行补充课程信息的讲义。

所有 profile 都会优先用 `meta.short-title` 作为页眉标题。省略时沿用 `meta.title`。讲义显式设置 `options.cover: false` 时不显示题头，页眉开关独立有效。

讲义题头不继承正文段距。主副标题的间距由 `spacing.handout-subtitle-gap` 控制，紧凑题头的下划线间距由 `spacing.handout-rule-gap` 控制。

通过 `theme-with` 覆盖 `type-scale.title` 和 `subtitle` 时，两种讲义题头都会采用新字号。可用 `handout-panel-title`、`handout-panel-subtitle`、`handout-compact-title`、`handout-compact-subtitle` 分别指定字号。一次调用中具体样式的设置优先。

### 文艺作品

单篇散文、随笔、短篇小说和现代诗可以用 `literary`。默认纸张为 A5，左右页边距各 21mm，上下各 19mm。题头与正文同页，段首默认缩进两个汉字。内置的 `themes.literary` 采用宋体、墨色正文和赭色署名，可替换为其他主题。

```typst
#import "@local/personal-typst-kit:0.3.0": literary, epigraph, scene-break

#show: literary.with(
  meta: (title: [渡口], author: [南枝], date: [初冬，江边]),
)

#epigraph[写给渡船上卖橘子的人]

船还在岸边，船头的橘子已经卖完了。

#scene-break()

回来时，老人的篮子里多了一把湿漉漉的伞。
```

| 设置 | 效果 |
| --- | --- |
| `options.title-style: "journal"` | 默认刊物式。篇名居左，署名居右。行宽不足时，署名另起一行靠右。 |
| `options.title-style: "centered"` | 居中题签。署名排在篇名和可选副标题下方。 |
| `meta.author` 或 `meta.authors` | 单个署名或多位署名的数组，例如 `([青山], [白石])`。姓名可用字符串或排版内容。两项都省略时匿名。 |
| `meta.date` | 在正文末尾右对齐显示日期或写作地点。 |
| `options.header`、`options.page-numbers` | 页眉默认关闭，页码默认开启。页眉启用后优先使用 `meta.short-title`。 |
| `options.cover`、`options.toc` | 题头默认显示，可设 `cover: false` 隐藏。目录默认关闭。 |

作品的标题默认不自动编号，草稿模式默认是 `"hide"`。需要按节编号时可传 `options.numbering: "1.1"`。较长的多章书稿可使用带独立封面和前言的 `book`。

- `epigraph(source: ...)[题记]` 排出一则短题记。可省略出处。
- `scene-break()` 用三个小圆点分隔场景，`marker: [＊]` 可替换分隔符。
- `stanza([第一行], [第二行], indent: 2em)` 保留分行，每节默认同页排版。比一页长的诗节应加 `breakable: true`。

[刊物式散文](../examples/literary/main.typ)和[居中题签](../examples/literary/centered.typ)共用同一篇正文。[现代诗样张](../examples/literary/poem.typ)展示诗节缩进、题记和篇末落款。

### Working Paper

`working-paper` 默认使用 `themes.academic`、A4、2.54cm 页边距、无页眉、正文从 1 开始和隐藏草稿水印。学术主题的正文与标题均使用 Noto Serif SC，标题通过较粗字重建立层级，并分别控制正文行距、段距、三级标题前后距、块级公式、figure、题注、列表和参考文献节奏。`options.front-matter` 接受：

- `cover-toc`：标题、署名、摘要置于封面，随后目录与正文；这是默认值。
- `title-page`：标题页后正文另起页，不生成目录。
- `inline`：标题、摘要与正文连续排在首页。

其他专用选项包括 `page-numbering-start: "body" | "document"` 和 `header: bool`。通用的 `paper`、`margin`、`toc-depth`、`numbering`、`draft-mode`、`bibliography` 仍可覆盖；`cover`、`toc` 不属于此 profile 的选项。

`options.front-matter-density` 接受 `compact | normal | relaxed`，只改变标题页和摘要区的垂直节奏，默认 `normal`。正文密度由主题决定，两者不会互相覆盖。`meta.course` 会显示为课程行；其他课程论文信息使用 `meta.extra-lines` 数组，例如 `([院系：计算机学院], [指导教师：某教师], [学号：20260001])`。

多作者使用 `meta.authors` 数组：

```typst
authors: (
  (name: [作者甲], affiliation: [机构], email: "a@example.org", corresponding: true),
  (name: [作者乙], affiliation: [机构], note: [共同一作]),
)
```

条目只接受 `name`、`affiliation`、`email`、`corresponding`、`note`；`name` 必填。省略 `authors` 和 `author` 时生成匿名稿；只提供旧 `author` 时按单作者处理，同时提供两者会报错。

可选英文块写为 `english: (title:, abstract:, keywords:)`。一旦出现，英文题名和摘要必填，关键词可省略。

## Themes 与编号

- `themes.teal`、`themes.ink`、`themes.warm`、`themes.blue`、`themes.academic`、`themes.literary`
- `densities.compact`、`densities.normal`、`densities.relaxed`
- `theme-with(base, colors:, fonts:, type-scale:, spacing:, styles:)`
- `numbering-presets.cjk-paper`、`chapter`、`decimal`、`roman-outline`

内置主题的 `spacing` 除正文、标题、公式、figure、题注、列表、脚注和参考文献 token 外，还覆盖目录、front matter、代码块与论文表格间距。三档 `densities` 会同时调整正文行距、段距、主要块间距和目录条目间距；`styles` 提供 `link-underline`、`bibliography-justify` 和 `bibliography-link-underline`。学术主题默认让参考文献左对齐、使用弱链接色且不加下划线；旧自定义主题缺少新增键时使用兼容回退值。

公式优先使用 `fonts.math`，默认是 New Computer Modern Math。中文标签和下标会继续查找 `fonts.body`。更换数学字体时可用 `theme-with(themes.blue, fonts: (math: ("New Computer Modern Math",)))`。

六套内置主题的正文默认使用 `densities.relaxed`，其中 `leading: 0.82em`、`paragraph-gap: 1.12em`。六类 profile 省略 `theme` 时均采用该节奏；显式传入内置主题时也生效。`densities.normal` 与 `densities.compact` 保留原值，自定义主题不会被 profile 强制覆盖。正文变松会改变部分文档页数；工作论文的独立 `front-matter-density` 仍默认 `normal`。

```typst
#import "@local/personal-typst-kit:0.3.0": themes, densities, theme-with
#let normal-paper = theme-with(themes.academic, spacing: densities.normal)
```

已有消费者升级到 0.2.4 后，若省略 `theme` 或直接传入内置主题，会跟随新的默认值。需要较紧凑的正文时，应显式覆盖 `densities.normal` / `densities.compact` 或自己选定的 token；仅关闭消费者的本地宽松开关不保证恢复旧布局。安装新版后仍须更新项目的版本化导入；已安装版本的行为以实际包源码为准。

## 核心组件

- `source-quote`、`callout`
- `figure-image`、`figure-grid`
- `code-block(title:, language:, breakable: auto | bool)[body]`、`steps`
- `cn-footnote`、`source-note`、`source-equation`
- `special-section`

图片必须传 `path(...)`、bytes 或 content；裸字符串会报错。图片 `alt` 使用字符串。

## 扩展

- Literary：`epigraph`、`scene-break`、`stanza`
- Manual：`prerequisites`、`revision-history`
- Handout：`learning-objectives`、`definition-box`、`worked-example`、`exercise`、`lesson-summary`、`response-area`、`student-only`、`teacher-only`
- Draft：`draft-note`、`todo`；由 profile 的 `options.draft-mode` 控制 `show | hide | error`。
- Working Paper：`theorem`、`lemma`、`proposition`、`definition`、`proof`、`remark`、`acknowledgements`、`paper-table`、`appendices`。

`response-area(rows:, label:, boxed:, ruled:)` 提供讲义内的中性作答区。`rows` 必须为正整数；颜色、边框和间距由当前主题控制，不接受项目视觉 token。

定理、引理、命题和定义按一级节共享计数，并可在元素后添加 Typst label 后使用 `@label` 引用。`proof` 自动显示结束方块；`remark` 默认不编号。`paper-table(caption:, note:, align:, inset:, header-fill:, outlined:, breakable:)[table(...)]` 提供轻量表头、边框、单元格 inset、表下注释和 caption 组合，但表格列与数据仍由调用者定义。

`acknowledgements` 生成进入目录的无编号节。`appendices(pagebreak:, numbering:, outlined:)[body]` 默认独立起页，将内部一级标题切换为“附录 A、B…”并进入目录。`working-paper` 还会把规范化作者、摘要和关键词同步写入 PDF/HTML 文档元数据。

### 引用和分页

- 定理、引理、命题与定义支持在正文中提前引用。默认附录使用 A.1、B.1 等编号。
- `paper-table` 默认允许分页。跨页表头用原生 `table.header` 声明，表尾注释和题注只出现一次。可在组件调用后添加标签并直接引用。仅当短表能在单页放下时使用 `breakable: false`。
- `callout` 的标题会跟随首段，长正文仍可跨页。
- 作者和关键词的文档属性支持纯文本、加粗、强调、链接文字及常用样式包装。复杂图形与动态内容应改用纯文本作为元数据。

## 讲义的学生版与教师版

`handout` 默认使用 `options.edition: "student"`。改为 `"teacher"` 后，`teacher-only[...]` 中的讲评和图形标注才会显示。只想在学生版显示的提示放入 `student-only[...]`。开关也适用于 HTML。共享源文件仍包含两个版本的正文。

```typst
#import "@local/personal-typst-kit:0.3.0": handout, exercise, response-area, teacher-only
#show: handout.with(
  meta: (title: [斜率练习]),
  options: (edition: "student", draft-mode: "error"),
)
#exercise(
  title: [练习一], points: 4, breakable: false,
  response: response-area(rows: 4, boxed: false),
  answer: [斜率为 $(5-1)/(2-0)=2$。],
)[经过 $(0,1)$ 与 $(2,5)$ 的直线斜率是多少？]
#teacher-only[可追问交换两点的顺序是否影响结果。]
```

- `exercise` 和 `worked-example` 均接受 `response`、`answer` 和 `breakable`。学生版显示 `response` 内容，教师版显示 `answer` 中的参考解答。若省略这两个参数，题干仍会显示。
- `breakable` 默认是 `true`。短题设置 `false` 后，题干与学生作答区会一起移到下一页。长解答仍可正常分页。
- `response-area` 默认带框并显示“作答区”。设 `boxed: false` 可留出等高空白。两种样式都支持 `ruled: true`、自定义 `label` 和 `label: none`。

## 注记与学术阅读

```typst
#import "@local/personal-typst-kit:0.3.0": book, theorem, proof, callout, source-equation
#show: book.with(
  meta: (title: [读书笔记]),
  options: (cover: false, toc: false, draft-mode: "hide", numbering: false),
)
#theorem(number: "2.3")[实数的平方非负。] <square>
#proof(breakable: false)[正数与负数的平方都为正，零的平方为零。]
#source-equation("2.7")[$x^2 >= 0$] <formula>
#callout(number: auto, title: [等号条件])[只有 $x=0$ 时等号成立。] <equality>
由 @square 得到 @formula，等号条件见 @equality。
```

- `callout` 默认不编号。传 `number: auto` 时自动顺序编号，传非空字符串或正整数时沿用外部编号。手工编号不占自动序号。默认引用前缀为“注记”，可传 `supplement` 修改。带编号的注记可用原生标签和 `@label` 引用。短注记可设 `breakable: false`。
- `theorem`、`lemma`、`definition` 和 `proposition` 默认按节共享编号。传 `number: "2.3"` 可保留教材原编号，不影响自动序列。`proof` 和 `remark` 默认允许分页。证明标题会跟随首段。
- `source-equation("2.7")[$...$]` 接收一个数学公式，编号不带外层括号。它生成带标签的原生块公式，按 Typst 的规则参与公式计数。
- `figure-image` 与 `figure-grid` 均支持 `credit: [来源说明]`。说明与题注放在一起，图片和图组可用原生标签引用。跨页正文里的其他资料来源可用 `source-note` 添加脚注。

## 排版参数

六个 profile 都支持 `options.numbering: false` 关闭正文标题自动编号。省略或传入 `none` 时采用该文档类型的默认编号。以下参数通过 `theme-with` 传入，完整示例见[预览和分发说明](USAGE.md)。

| 分组 | 参数 | 默认值 |
| --- | --- | --- |
| `spacing` | `first-line-indent` | 2em |
| `spacing` | `prose-tracking`、`code-tracking` | 0em |
| `spacing` | `handout-subtitle-gap`、`handout-rule-gap` | 0.76em、0.82em |
| `spacing` | `literary-title-tracking`、`literary-byline-tracking` | 0.055em、0.15em |
| `spacing` | `literary-title-gap`、`scene-gap` | 2.1em、1.38em |
| `spacing` | `stanza-gap`、`verse-leading` | 1.55em、0.96em |
| `spacing` | `exercise-gap` | 1em |
| `spacing` | `response-row-height` | 1.35em |
| `spacing` | `callout-title-gap` | 0.75em |
| `type-scale` | `footnote`、`callout` | 9pt、10pt |

正文设置字距后，可保留 `code-tracking: 0pt`，避免长命令被额外拉宽。目录条目间距用 `outline-entry-gap` 设置，参考文献可单独调整 `bibliography-leading` 和 `bibliography-gap`。
