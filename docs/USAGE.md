# 预览、锁定版本与交付源码

## 直接查看样张

在仓库根目录执行以下命令。示例从相对路径导入 `lib.typ`，因此无需安装全局包。中文字体要求见[字体说明](FONTS.md)。

```powershell
typst compile --root . examples/lesson/student.typ student.pdf
typst compile --root . examples/lesson/teacher.typ teacher.pdf
typst compile --root . examples/reading/main.typ reading.pdf
typst compile --root . examples/literary/main.typ prose.pdf
typst compile --root . examples/literary/centered.typ centered.pdf
typst compile --root . examples/literary/poem.typ poem.pdf
```

写散文时，可以把正文放进 [prose.typ](../examples/literary/prose.typ)，由 [main.typ](../examples/literary/main.typ) 设置篇名与署名。两种题头共用同一份正文。写诗时，参照 [poem.typ](../examples/literary/poem.typ) 用 `stanza` 给每个诗节分行。

学生和教师入口共用 [shared.typ](../examples/lesson/shared.typ)。这两个入口各自选择输出版本。对照两份 PDF 时，先检查题目和图形条件是否一致，再检查学生版是否只留下题干、基础图形和作答空间。教师版会补出辅助线和参考答案。

## 在 VS Code 中预览

用 VS Code 打开整个项目根目录，安装 [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)。先打开 `student.typ`，按 Ctrl+Shift+P，运行 `Typst Pin Main`，再搜索 `Typst Preview` 并启动预览。这样编辑 `shared.typ` 时也能看到学生版。

切换到教师版时，打开 `teacher.typ` 并重新固定入口。若提示某个文件超出根目录，请检查设置项 `Tinymist Root Path`。根目录应包含入口、模板和配图。详细操作见 [Tinymist 的 VS Code 使用说明](https://github.com/Myriad-Dreamin/tinymist/blob/main/editors/vscode/README.md)。

## 在另一个项目中锁定包版本

从选定的模板源码目录运行 `scripts/install-local.ps1` 或 `scripts/install-local.sh`。在使用方项目的单一适配文件中写明导入版本。

```typst
#import "@local/personal-typst-kit:0.3.0": handout, themes, theme-with, densities

#let reading = theme-with(
  themes.teal,
  type-scale: (body: 11.5pt, footnote: 9.5pt, handout-compact-title: 18pt),
  spacing: densities.relaxed + (
    first-line-indent: 0pt,
    prose-tracking: 0.02em,
    code-tracking: 0pt,
    list-block-gap: 1em,
  ),
)

#let lesson = handout.with(
  theme: reading,
  options: (title-style: "compact", draft-mode: "error", numbering: false),
)
```

在项目入口中导入 `lesson`，例如 `#show: lesson.with(meta: (title: [读图练习]))`。标题已有原教材题号时，`numbering: false` 可以避免重复编号。

升级前记录原包版本、模板提交、编译器和字体。保留旧版包，在隔离入口改用新版本，再按[模板演进流程](TEMPLATE_EVOLUTION.md)运行消费者测试。脚本会检查编译器实际读到的模板入口。若旧版和新版都写着同一个版本号，应同时核对源码提交或文件哈希。

## 随项目附上模板

若收件人需要独立编译，可在交付目录中使用以下布局。模板目录直接复制选定版本的四项内容，保留许可证。

```text
project/
  main.typ
  assets/
  template/
    lib.typ
    typst.toml
    LICENSE
    src/
```

入口使用 `#import "template/lib.typ": handout, figure-image`。调用方用 `path("assets/diagram.svg")` 构造图片路径。将编译器版本、模板提交和字体清单附在项目说明里。在新目录解压后，进入 `project`，执行 `typst compile --root . main.typ main.pdf`，再检查图片、引用、字体和分页。

师生开关只控制渲染内容。**共享源码含有教师答案。** 如果学生只能看题目，请只发已检查的学生版 PDF。若需要发源码，应另行准备不含教师答案和私有路径的版本。
