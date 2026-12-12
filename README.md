# personal-typst-kit

一个中文优先、视觉基底一致且可换主题的 Typst 0.15+ 文档工具包，覆盖工作论文、随和论文、书稿、文艺作品、技术指南和学习者讲义。

## 先看样张

从仓库根目录编译下列入口即可预览当前源码。这里的 0.3.0 是待审阅版本。

- [短篇散文](examples/literary/main.typ)采用 A5 刊物式题头，篇名与署名左右分列。也可以选[居中题签](examples/literary/centered.typ)或查看[现代诗](examples/literary/poem.typ)。
- [学生版](examples/lesson/student.typ)和[教师版](examples/lesson/teacher.typ)共用[一道几何题的图形和题干](examples/lesson/shared.typ)，分别显示无框作答区或辅助线与解答。
- [教材样章](examples/reading/main.typ)展示原文编号、公式和注记的交叉引用，也示范了如何给插图添加来源说明。
- [使用指南](docs/USAGE.md)包含编译命令、Tinymist 预览、版本锁定及随项目附上模板源码的方法。

## 安装

克隆仓库后运行：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install-local.ps1
```

Linux：

```bash
bash scripts/install-local.sh
```

安装后使用版本化本地包导入：

```typst
#import "@local/personal-typst-kit:0.3.0": working-paper, themes, theorem

#show: working-paper.with(
  meta: (
    title: [文档标题],
    authors: ((name: [作者], affiliation: [示例机构]),),
  ),
  theme: themes.academic,
  options: (front-matter: "inline"),
)

= 引言

#theorem[正式工作论文中的定理、定义、引理和命题按节共享计数。]
```

## 设计边界

- 组件表达语义，主题表达视觉，profile 表达文档结构。
- PDF 是完整支持目标；HTML 是实验目标。
- 项目图片和 Bib 由调用方构造 `path(...)` 后传入，包不会猜测项目路径。
- 默认不包含字体文件；字体清单和 fallback 见 `docs/FONTS.md`。

完整 API 见 `docs/API.md`，六类可编译入口见 `examples/`。`paper` 保留随和风格，`working-paper` 提供正式学术结构。真实消费者推动模板演进时，遵循 `docs/TEMPLATE_EVOLUTION.md`。

六套内置主题默认采用宽松正文。行距 `0.82em`、段距 `1.12em`，标题、公式、图表、列表、参考文献与目录条目间距随 `densities.relaxed` 调整。需要较紧凑的正文时，可通过 `theme-with(theme, spacing: densities.normal)` 或 `densities.compact` 显式覆盖；自定义间距仍优先。

`working-paper` 的 `options.front-matter-density` 单独控制封面容量。课程信息使用 `meta.course` 与通用 `meta.extra-lines`，不在公共包中固化学号或院系模型。升级后应检查长表、注记与章节引用。

从旧版升级时，先运行安装脚本生成独立的 0.3.0 本地包，再把项目导入改为 `@local/personal-typst-kit:0.3.0` 并重新编译。旧版包目录保留，消费者文件不会由安装脚本自动修改。

`handout` 的标题区默认使用 `options.title-style: "panel"`；需要更接近传统讲义的紧凑题头时，可切换为 `"compact"`。

## 验证

```powershell
powershell -ExecutionPolicy Bypass -File scripts/test.ps1
powershell -ExecutionPolicy Bypass -File scripts/render-review.ps1
```

CI 会检查 PDF 字体、编号、分页和元数据。本地运行完整检查时，在编译后执行 `python -m pip install pypdf==6.10.0` 和 `python scripts/check-output.py`。

## License

模板源码采用 MIT License。字体、示例素材仍遵循各自来源和许可证。
