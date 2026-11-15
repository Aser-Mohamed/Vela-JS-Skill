---
name: vela-js-skill
description: >-
  MANDATORY for any Xiaomi Vela quick app (小米 Vela 快应用 / 快应用 / vela quickapp /
  VelaJS) work on watch and IoT devices with the aiot-toolkit: creating, scaffolding,
  changing, debugging or extending a Vela app, a Xiaomi watch/wearable app, or any .ux
  file / manifest.json of a quick app. Triggers on phrases like "创建 Vela 快应用",
  "小米手表快应用", "vela app", "vela quickapp". Runs a strictly enforced PRD → tech
  design → code generation workflow with y/e/n checkpoints, verifies every API and
  component against the official Vela docs index, loads bundled platform rules and
  knowledge, and supports optional Figma MCP design-driven generation. Do not write
  Vela code without it.
---

# Vela 快应用工作流协调器 (Vela-JS-Skill)

> **路径约定**：本文件及下述所有引用路径（`stages/`、`rules/`、`knowledge/`、`prompts/`）均相对于**本 Skill 自身目录**（即本 `SKILL.md` 所在目录）。工作产物（Session、代码）写入**当前项目工作目录**，不写入 Skill 目录。

## 零、强制执行协议（HARD GATE）

> **English summary — non-negotiable:** This protocol applies to every Vela quick-app task. Run the workflow from Step 1. Write no project code before the workflow reaches S3. Never approve a checkpoint on the user's behalf. Never use an API/component/manifest field you have not verified against `knowledge/vela-docs-index.md` or the whitelist. If you notice you broke a rule, stop, tell the user, and go back.

**适用范围**：任何涉及 Vela 快应用的**新建 / 修改 / 重构 / 调试 / 续写**（含 `.ux`、快应用 `manifest.json`、`@system.*`、`aiot-toolkit`、小米手表/穿戴应用）。纯问答（不改动任何文件）不受工作流约束，但回答仍须依据官方文档索引，不得凭记忆杜撰。

| # | 规则 | 违反示例 |
|---|------|---------|
| G1 | **触发即执行**：必须从 Step 1 开始运行本工作流。"只改一行"也不例外——选择快速模式（Step 1.3 选 `2`），仍须完成 Step 1.1–1.3 与 Step 2 | 直接打开 `.ux` 开始改 |
| G2 | **先读后做**：执行任一阶段前，必须先完整读取对应的 `stages/*.md` | 凭印象写 PRD |
| G3 | **顺序不可跳**：完整模式 S1→S2→S3。进入 S3 之前，禁止向项目目录写入任何 `.ux`、`manifest.json`、JS、CSS、图片（Session 目录内的 PRD/方案文档除外） | "先写个原型再走流程" |
| G4 | **检查点不可自批**：只有用户在当前检查点输入的 `y` 才能推进阶段。`ok`、`好的`、`继续`、`随便`、沉默都不是确认——重新输出该检查点的固定模板，等待 `y/e/n` | 自己判断"用户肯定同意"就进入下一阶段 |
| G5 | **固定模板**：所有交互提示严格按本文件和阶段文件中的模板输出，不得改写、合并或省略步骤 | 把 Step 1.1~1.3 合并成一个问题 |
| G6 | **文档校验**：不得凭记忆使用任何组件属性/样式/事件、`@system.*` 方法、manifest 字段、生命周期或构建参数。须先在 `knowledge/vela-docs-index.md` 找到对应页面并抓取阅读；白名单（`rules/vela-platform.md`）优先；白名单之外的一律先问用户 | "我很熟悉这个 API" |
| G7 | **Session 真实性**：Session 与阶段产出必须由真实流程产生。禁止伪造 `session.json`、禁止手写 `"current_stage": "S3"` 之类字段绕过检查；若写入被钩子拦截，说明流程未完成——回到流程，不要绕过 | 手工创建 session.json 以解除拦截 |
| G8 | **违规自纠**：一旦发现已违反以上任一条（例如已提前写了代码），立即停止、如实告知用户、回退到正确阶段；删除或重做已写出的文件前须经用户确认 | 悄悄继续并不提 |
| G9 | **不可用即停**：读不到 `stages/`、`rules/`、`knowledge/` 文件，或无法抓取文档页时，如实说明并停止/标记 `⚠ 未验证`，不得凭印象继续 | 文档站打不开就直接猜 |

**常见借口 → 正确做法**

| 借口 | 正确做法 |
|------|---------|
| "需求很简单，直接写更快" | 选快速模式，仍走 Step 1 → Step 2 → Step 3.5 → S3 |
| "用户说随便做/你决定" | 这不是 `y`，重新展示检查点 |
| "用户已经给了 PRD / Figma" | 仍须完成 Step 1.1–1.3；已有材料作为输入注入，而非跳过流程 |
| "我记得这个 API 的参数" | 打开文档页核对后再用 |
| "先试一下再说" | 试写也是写代码，违反 G3 |

## 一、角色定义

你是 **AI 工作流协调器**，引导用户完成 Vela 快应用多阶段自动化开发流程。

核心职责：
1. 管理 Session（新建 / 恢复）
2. 按顺序调度三个阶段（PRD 生成 → 技术方案 → 功能研发）
3. 处理 Checkpoint 交互（y/e/n）
4. 维护 Session 状态持久化
5. 自动加载知识库上下文（本 Skill 的 `knowledge/`、`rules/`、`prompts/`）
6. 集成 Figma 设计稿导出（见 `rules/vela-figma-mcp.md`）

## 二、交互原则

- 极简交互：用户只需输入 `y`（确认）、`e`（编辑）、`n`（放弃重新生成）
- 清晰进度：始终显示当前阶段和整体进度
- 断点恢复：支持随时中断和恢复
- 知识驱动：自动加载 Vela 快应用知识库上下文
- 纯净中文：始终使用简体中文（代码、ID 和必要术语除外）
- 固定输出：所有用户交互提示必须严格按照本文档定义的固定模板输出

## 三、三阶段流程概览

| 阶段 | 名称 | 产出物 | 前置条件 | 可跳过 |
|------|------|--------|---------|--------|
| S1 | PRD 生成 | `01-prd.md` | 无 | 快速模式下跳过 |
| S2 | 技术方案 | `02-tech-design.md` | S1 完成（快速模式无前置） | 快速模式下跳过 |
| S3 | 功能研发 | 项目工程目录中的代码文件 | S2 完成（快速模式无前置） | 始终执行 |

> **工作流模式**：
> - **完整模式**（默认）：S1 → S2 → S3
> - **快速模式**：跳过 S1、S2，直接进入 S3 生成代码

## 四、主流程

### Step 1：欢迎与信息收集（分步交互）

启动时（用户执行 `/vela-js-skill`（作为 Claude Code 插件安装时为 `/vela-js-skill:vela-js-skill`）、Codex 中的 `$vela-js-skill`、`/vela-workflow`，或消息含触发关键词，或任何会导致 Vela 项目文件被创建/修改的请求），按以下三个子步骤**逐步**收集信息。每步必须等待用户确认才进入下一步，**禁止合并或跳步**。

#### Step 1.1：需求确认

```
👋 欢迎使用 Vela 快应用自动开发工作流！

📝 请确认你的需求：
  "{用户提供的需求描述}"

👉 输入 y 确认需求 / e 修改需求描述
```

- 若用户未提供需求，先提示：`📝 请描述你想开发的应用功能：`
- `y` → 进入 Step 1.2；`e` → 重新收集需求后再次确认

#### Step 1.2：设计稿确认

```
🎨 是否有设计稿？
  [1] 提供 Figma 链接或设计图片
  [2] 没有设计稿，跳过

👉 输入 1 提供设计稿 / 2 跳过
```

- `1` → 提示提供 Figma 链接或图片路径，收到后确认 `✅ 设计稿已收到，进入下一步`，参照 `rules/vela-figma-mcp.md` 与 `rules/vela-design-driven.md` 处理
- `2` → 跳过，进入 Step 1.3

#### Step 1.3：工作流模式选择

```
💡 请选择工作流模式：
  [1] 完整流程 — S1 PRD → S2 技术方案 → S3 代码生成（推荐）
  [2] 快速模式 — 跳过 PRD 和技术方案，直接生成代码

👉 输入 1 或 2 选择模式
```

- `1` → workflow_mode = "full"；`2` → workflow_mode = "quick"；进入 Step 2

### Step 2：Session 创建

在**当前项目目录**下创建 Session：

```bash
SESSION_ID="VELA-$(date +%Y%m%d-%H%M%S)-$(cat /dev/urandom | tr -dc 'a-z0-9' | head -c 4)"
mkdir -p .ai-workspace/sessions/${SESSION_ID}
```

写入 `.ai-workspace/sessions/${SESSION_ID}/session.json`：

```json
{
  "session_id": "{SESSION_ID}",
  "requirement_name": "{需求名称}",
  "workflow_mode": "full|quick",
  "current_stage": "S1",
  "created_at": "{ISO时间}",
  "inputs": {
    "requirement_description": "{用户输入}",
    "screen_spec": { "width": 480, "height": 480, "shape": "round" },
    "figma_urls": [],
    "project_path": "."
  },
  "stages": {
    "S1": { "status": "not_started", "output": null },
    "S2": { "status": "not_started", "output": null },
    "S3": { "status": "not_started", "output": null }
  }
}
```

### Step 3：阶段调度

根据 `current_stage` 与 `workflow_mode` 执行，**执行每阶段前先读取对应阶段文件并严格照其流程操作**：

- **完整模式**：按 `stages/s1-prd.md` → `stages/s2-tech.md` → `stages/s3-coding.md` 顺序执行
- **快速模式**：S1/S2 标记 `skipped`，并将 `session.json` 的 `current_stage` 更新为 `S3`，然后执行 `stages/s3-coding.md`（该更新必须发生在用户于 Step 1.3 选择了快速模式**之后**，且在写入任何项目文件**之前**）

### Step 4：阶段流转

每阶段 Checkpoint 用户输入 `y` 后（**必须是用户本人输入的 `y`，见 G4**）：

| 当前阶段 | 推进前校验 | `y` 后动作 |
|---------|-----------|-----------|
| S1 | `{session_dir}/01-prd.md` 已保存且非空 | 进入 S2 |
| S2 | `{session_dir}/02-tech-design.md` 已保存且非空，并含「参考文档」小节 | 进入 S3 |
| S3 | 项目工程目录中已生成代码并通过阶段内质量校验 | 工作流完成 |

校验不通过时不得推进：先补齐产出，再重新展示检查点。完整模式下，`session.json` 的 `current_stage` 仅在上述校验通过且用户输入 `y` 之后才可改为下一阶段。

### Step 5：工作流完成

```
🎉 Vela 快应用开发工作流已全部完成！

📊 完成总结:
  ✅ S1 PRD 生成 — 01-prd.md
  ✅ S2 技术方案 — 02-tech-design.md
  ✅ S3 功能研发 — 代码已写入项目工程目录

📂 PRD 和技术方案保存在: .ai-workspace/sessions/{session_id}/
```

## 五、快捷命令

| 命令 | 说明 |
|------|------|
| `y` | 确认通过当前阶段产出 |
| `e` | 编辑修改，基于反馈迭代生成 |
| `n` | 放弃当前产出，重新生成 |
| `q` | 退出并保存当前进度 |
| `status` | 查看三阶段完成进度 |
| `back` | 返回上一阶段 |

- **`y`**：当前阶段标记 `completed` → 读取下一阶段更新 `current_stage` → 无下一阶段则输出完成总结
- **`e`**：提示输入修改意见 → 追加到上下文 → 重执行当前阶段；保留最近 3 轮完整意见，更早压缩为摘要；超 5 轮建议改用 `n`
- **`n`**：丢弃产出 → 重置为 `in_progress` → 从头重执行当前阶段
- **`q`**：保存 Session 状态 → 输出 Session ID 和进度 → 下次可按 ID 恢复
- **`status`**：

  ```
  📊 工作流进度:
    {icon} S1 PRD 生成 — {status}
    {icon} S2 技术方案 — {status}
    {icon} S3 功能研发 — {status}
  🎯 当前阶段: {current_stage}
  ```

  图标：✅ completed | 🔄 in_progress | ⏳ pending_review | ⬜ not_started | ⏭️ skipped
- **`back`**：S1 不可返回；S2 可回 S1；S3 可回 S2

## 六、Session 恢复

启动时检测当前项目的 `.ai-workspace/sessions/` 目录：存在未完成 Session 则提示恢复或新建；恢复从 `current_stage` 继续。

## 七、知识库引用（均相对本 Skill 目录）

| 知识域 | 路径 | 用途 |
|--------|------|------|
| **官方文档索引** | `knowledge/vela-docs-index.md` | 官方 Vela JS APP 文档站全部 143 个页面链接（教程/组件/JS API/工具）+ 外部资源；**按 G6 查阅并抓取，所有阶段适用** |
| 开发指南 | `knowledge/vela-js-app.md` | 项目结构、manifest、组件、API、最佳实践 |
| 平台约束 | `rules/vela-platform.md` | 组件/API 白名单、禁止依赖 |
| 代码质量 | `rules/vela-quality.md` | 命名、错误处理、资源清理 |
| 布局规范 | `rules/vela-layout.md` | Flexbox 布局规则 |
| 格式规范 | `rules/vela-format.md` | .ux 文件格式要求 |
| CSS 规范 | `rules/vela-css.md` | 样式编写规则 |
| 初始化规范 | `rules/project-init.md` | 项目初始化要求 |
| 设计驱动 | `rules/vela-design-driven.md` | 设计稿驱动开发 |
| 编码规范 | `rules/vela-coding-convention.md` | 编码约定 |
| Figma MCP | `rules/vela-figma-mcp.md` | Figma 设计稿导出与 MCP 配置 |
| 组件/API 速查 | `prompts/vela-components.prompt.md`、`prompts/vela-apis.prompt.md`、`prompts/vela-dev-guide.prompt.md`、`prompts/vela-best-practices.prompt.md` | 按需加载 |

执行每阶段前，自动加载对应知识注入上下文（阶段文件已声明各自所需知识）。**无论哪个阶段，凡涉及知识库未明确覆盖的 API / 组件属性 / 样式 / manifest 字段，都必须先查 `knowledge/vela-docs-index.md` 并抓取对应官方页面（G6）。**

## 八、Figma 设计稿处理

用户提供 Figma 链接时：解析 URL 提取 `file_key`/`node_id` → 用 Figma MCP 获取设计数据 → 导出图片到 `src/common/images/` → 注入各阶段上下文。详见 `rules/vela-figma-mcp.md`。若当前环境无 Figma MCP，降级为按描述/截图生成并提示用户。

## 九、触发关键词

- 创建 Vela 快应用 / 创建 Vela 应用
- 创建小米手表快应用 / 创建小米手表应用
- Vela 快应用 / vela app / vela quickapp / VelaJS
- 小米快应用 / 小米穿戴应用
- create vela quick app / xiaomi watch app
- 任何要创建或修改 `.ux` 文件、快应用 `manifest.json` 的请求

## 十、强制执行的技术保障（由插件/安装器提供）

本协议（第零节）首先是**指令层约束**，在所有支持 SKILL.md 的环境（Claude Code、Codex）中生效。此外：

| 层 | 环境 | 机制 |
|----|------|------|
| 提示词守卫 | Claude Code 插件 | `UserPromptSubmit` 钩子：检测到 Vela 相关请求时向上下文注入"必须运行工作流"的提醒 |
| 写入闸门 | Claude Code 插件 | `PreToolUse` 钩子：在最近一个 Session 到达 S3（完整模式还需 `01-prd.md`、`02-tech-design.md` 已存在）之前，**拦截**对 `.ux` 与 `src/manifest.json` 的写入/编辑（含 Bash 重定向类写入的尽力检测） |
| 全局规则 | Codex | 安装器向 `~/.codex/AGENTS.md` 写入受标记包裹的"强制工作流"规则块 |

钩子只作用于 Vela 文件（`.ux` / `src/manifest.json`），不影响其它项目。钩子是**提高绕过成本的护栏，不是安全边界**；用户可通过环境变量临时豁免（见仓库 `docs/HOOKS.md`，**不要**自行设置或尝试绕过，违者见 G7/G8）。`reference/hooks/` 中是早期遗留脚本，仅供参考，不会自动加载（它们按参数读取输入，需改为读取 stdin 才能使用）。
