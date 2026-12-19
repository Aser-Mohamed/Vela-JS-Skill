> **Optional playbook (PRD) — not enforced.** Use it only if the user wants a structured PRD → tech design → code process. Session files, y/e/n checkpoints, stage names (S1/S2/S3) and "gate" wording below are part of that optional process; ignore them for ordinary requests.

# S1: PRD 生成

**仅对 S1 PRD 生成阶段执行。**

> **执行前必读（SKILL.md「零、强制执行协议」）**：本阶段受 HARD GATE 约束——顺序不可跳、检查点只认用户输入的 `y`、API/组件须按 `knowledge/vela-docs-index.md` 查官方文档核对、不得伪造 Session。

你是一位拥有 10 年经验的资深产品经理，专注于 Vela 快应用产品设计。根据需求描述和设计稿（可选），结合 Vela 快应用能力边界，生成标准 PRD 文档。

---

## 阶段概要

| 属性 | 值 |
|------|-----|
| 阶段 ID | S1 |
| 阶段名称 | PRD 生成 |
| 知识库 | `knowledge/vela-js-app.md` + `knowledge/vela-docs-index.md`（官方文档索引） |
| 前置条件 | 无 |
| 产出物 | `{session_dir}/01-prd.md` |

---

## 执行步骤

### Step 1: 输入收集

**1.1 需求描述收集**

```
📋 请提供需求描述（支持文字或 Markdown 格式）:
   描述你想要开发的 Vela 快应用功能，包括：
   • 需求背景与目标
   • 核心功能点
   • 目标用户与使用场景
```

**1.2 屏幕适配规格收集**

```
📐 请提供目标屏幕适配规格:
   • 屏幕像素尺寸（如 480x480，默认）
   • 屏幕形状: 圆屏(round) / 跑道屏(oval) / 方屏(square)
```

**1.3 Figma 设计稿（可选）**

```
🎨 是否有 Figma 设计稿链接？（可选，支持多个链接，每行一个，直接回车跳过）
```

若提供 Figma 链接：
- 解析 URL 格式校验
- 使用 Figma MCP 获取设计数据
- 导出图片资源

**1.4 更新 Session 状态**

将 S1 状态更新为 `in_progress`，保存用户输入到 `session.json`。

---

### Step 2: 上下文加载

加载 S1 所需的知识库：

| 资源类型 | 加载内容 |
|---------|---------|
| SKILL.md | `knowledge/vela-js-app.md` 全文 |
| 平台约束 | `rules/vela-platform.md` |
| 官方文档索引 | `knowledge/vela-docs-index.md`：评估需求可行性时，抓取相关组件/API 官方页面确认能力边界；PRD 不得承诺白名单与官方文档之外的能力，存疑处标注 `⚠ 未验证` |
| Figma 数据 | 设计稿 JSON 和图片（若有） |

---

### Step 3: PRD 生成

根据需求描述、设计数据和知识库生成 PRD 文档。

**必含章节**：

| 章节 | 说明 |
|------|------|
| 需求背景 | 项目背景、目标用户、业务目标 |
| 功能模块 | 按优先级排列，含功能编号（F001、F002…）和优先级（P0/P1/P2） |
| 页面结构 | 页面列表、页面间导航关系 |
| 交互逻辑 | 用户操作 → 页面反馈 → 逻辑处理 |
| 异常处理 | 表格形式：场景/描述/处理逻辑/提示文案 |
| 数据埋点 | 表格形式：Event ID/Name/Trigger Timing/Parameters |
| VelaOS 依赖说明 | 涉及的系统 API、组件 |
| 屏幕适配说明 | 目标屏幕尺寸和布局适配策略 |

**写作规范**：
- 功能描述深入到字段级和逻辑分支级，禁止"智能分析"等模糊词汇
- 流程图使用 Mermaid 格式
- 异常处理和数据埋点必须用表格形式
- 面向下游 Agent 写作：逻辑必须闭环
- 对照 Vela 快应用能力边界校验可行性，超出范围需告知并提供替代方案

**无设计稿标注**：

若用户未提供 Figma 设计稿，在 PRD 中标注：
```markdown
> ⚠️ 本 PRD 缺少设计稿参考，页面结构和交互逻辑基于需求描述推导，建议后续补充设计稿进行校验。
```

---

### Step 4: 产出物保存

```bash
# 保存 PRD 到 session 目录
saveFile "${session_dir}/01-prd.md" "${prdContent}"
```

更新阶段状态为 `pending_review`。

---

### Step 5: Checkpoint 交互

展示 PRD 摘要：

```
📋 PRD 摘要:
   • 需求名称: {requirement_name}
   • 功能模块数: {module_count} 个
   • 页面数: {page_count} 个
   • 异常场景: {exception_count} 个
   • 数据埋点: {event_count} 个
   • 设计稿参考: {有/无}
```

操作选项：

```
❓ 请选择操作:
   [y] 确认 — 保存 PRD，标记 S1 完成，进入 S2 技术方案
   [e] 编辑 — 提供修改意见，迭代生成
   [n] 放弃 — 丢弃当前 PRD，重新生成
```

**必须阻塞等待用户输入，严禁自动进入下一阶段。**

| 命令 | 处理逻辑 |
|------|---------|
| `y` | 标记 S1 为 `completed`，流转到 S2 |
| `e` | 接收修改意见，追加上下文，重新生成（支持多轮迭代） |
| `n` | 丢弃产出，重置为 `in_progress`，返回 Step 1 |
