# 仓库结构索引

状态：当前结构索引
最后更新：2026-12-12 (Asia/Shanghai)

## 根目录与入口

- `lib.typ`：唯一公共门面。
- `typst.toml`：0.3.0 包元数据和最低编译器版本。
- `README.md`、`docs/`：中文用户文档、API 指南和模板演进流程。

## 源码

- `src/foundation/`：验证、主题/草稿上下文、编号、共享 shell。
- `src/themes/`：主题 schema、六套预设和覆盖函数。
- 六套内置主题共享宽松正文默认；密度预设仍由主题层负责，profile 不强制覆盖调用方主题。
- `src/components/`：跨 profile 的通用语义组件。
- `src/profiles/`：paper、working-paper、book、literary、manual、handout 构造器。
- `src/extensions/`：working-paper、literary、manual、handout 和 draft 专用能力。

## 验证与工具

- `examples/`：六类文档与主题画廊。`lesson/` 将同一正文渲染为学生和教师版，`reading/` 用书稿展示学术阅读组件，`literary/` 包含同稿两种题头和诗作。
- `docs/USAGE.md`：样张编译、Tinymist 预览、包版本与随附源码说明。
- `tests/`：公共入口、正文密度视觉回归、非法配置和本地包导入测试。
- `tests/default-density.typ`：六类 profile 的默认正文参数与 normal、compact、自定义覆盖检查，通过编译输入选择场景。
- `scripts/`：安装、字体检查、编译、视觉渲染和参数化消费者冒烟脚本。
- `scripts/check-output.py`：用 pypdf 检查生成文件的编号、字体、元数据、分页、链接、师生版内容与阅读样章引用。
- `.github/workflows/`：Windows/Linux 自动验证。

## Agent 文档与隐私

- `AGENTS.md` 是最小启动入口；稳定计划和结构索引提交到 `docs-agent/`。
- `docs-agent/logs/`、`sessions/`、构建输出和渲染产物由 `.gitignore` 排除。
