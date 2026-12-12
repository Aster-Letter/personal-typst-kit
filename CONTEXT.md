# personal-typst-kit 术语表

最后更新：2026-12-12 (Asia/Shanghai)

## 稳定术语

- **Foundation（基础层）**：验证、主题上下文、编号、目标检测和共享排版工具；不表达具体文档类型。
- **Semantic Component（语义组件）**：描述内容“是什么”的通用块，例如来源引文、提示、步骤和图组。
- **Theme（主题）**：颜色、字体、字号尺度、间距和轮廓 token 的完整集合；不决定封面或目录结构。
- **Profile（文档配置）**：paper、working-paper、book、literary、manual、handout 六种页面结构组合，负责封面、前置页、目录、页码和标题体系。
- **Extension（扩展）**：只服务单一场景或写作阶段的能力，例如修订记录、练习块和草稿标记。
- **Public Facade（公共门面）**：根部 `lib.typ`；使用者无需直接导入 `src/`。
- **Project Resource（项目资源）**：图片、Bib 等由使用者项目拥有的文件；必须在调用方构造路径或内容后传给包。

## 边界规则

- 被至少两个 profile 使用的稳定语义能力才进入核心组件。
- 主题变化不复制组件；profile 变化不复制主题。
- PDF 布局是正式承诺；HTML 只承诺内容可读和结构合理。
