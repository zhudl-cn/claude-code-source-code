# Claude Code v2.1.88 — 源码学习项目

> 本文件是 Claude Code 的**项目记忆**，会在每个 session 自动加载。
> 目的：把"这是一个什么项目 / 怎么读它 / 边界在哪"一次讲清楚，避免重复解释。

## 项目本质

- 这不是一个在开发的产品仓库，而是从 npm `@anthropic-ai/claude-code@2.1.88` **反编译解包**出来的 TypeScript 源码，用于**研究与学习**。
- 发布包只有一个 bundle 好的 `cli.js` (~12MB)；`src/` 是还原出的 1884 个 `.ts/.tsx` 文件、512K LOC。
- **版权归 Anthropic**。仓库仅作技术研究用途，不得商用。

## 学习定位（重要）

**阅读目标**：看懂 Claude Code CLI 的整体架构与关键机制——Query 引擎、Tool 系统、状态管理、遥测、远程控制、MCP 集成、Skill/Plugin、Ink TUI 渲染、远程会话等。

**非目标**：
- 不修改 `src/` 下任何文件（只读学习）。
- 不尝试 Option C（Bun 完整构建，需要 Anthropic 内部配置）。
- 不复制/分发源码。

## 重要边界条件

- **108 个模块缺失**：daemon、contextCollapse、bridge/assistant、skillSearch 等被 `feature()` 门控的内部模块**不在包里**，被 Bun 编译期 DCE 掉了。遇到 `Could not resolve` 时基本是这些。详见 `README_CN.md`。
- **`feature('FLAG')`**：Bun 编译期 intrinsic。`stubs/bun-bundle.ts` 默认返回 `false`，因此所有 feature-gated 分支都死。
- **`MACRO.X`**：Bun `--define` 注入的常量（如 `MACRO.VERSION`）。`scripts/transform.mjs` 用字符串替换来近似。
- **`bun:ffi`**：原生代理支持，已 stub。
- 构建用 `npm run build`（esbuild，尽力而为，见 `QUICKSTART.md`）或 `npm run check`（仅类型检查）。

## 目录速查表

**根目录**：
- `README.md` / `README_CN.md` — 项目说明、缺失模块列表、架构总览
- `QUICKSTART.md` — 构建路径（A 跑预编译 / B esbuild / C Bun）
- `docs/en/` · `docs/zh/` — 5 篇深度分析报告（遥测、代号、卧底模式、远程控制、路线图）
- `scripts/` — `prepare-src.mjs` · `transform.mjs` · `stub-modules.mjs` · `build.mjs`
- `stubs/` — Bun intrinsic 替身（`bun-bundle.ts` / `macros.ts` / `global.d.ts`）
- `vendor/` — 原生模块源码存根（audio-capture / image-processor / modifiers-napi / url-handler）
- `tools/`, `types/`, `utils/` — 少量顶层工具/类型碎片（不是主源码）

**src/ 顶层文件（核心入口）**：
- `main.tsx` — 应用入口，CLI 解析、副作用预热（keychain/MDM 预取）
- `entrypoints/cli.tsx` — commander CLI 定义
- `entrypoints/init.ts` — 遥测与运行时初始化
- `entrypoints/sdk/` — Agent SDK 对外 schema/types
- `QueryEngine.ts` — 查询引擎，流式多轮调用核心
- `query.ts` — `query()` 对外入口，会话循环
- `Tool.ts` — Tool 类型与 `ToolUseContext` 定义
- `tools.ts` — 工具注册与分发
- `Task.ts` / `tasks.ts` — Task (子代理) 抽象
- `commands.ts` — 斜杠命令系统
- `context.ts` — `getSystemContext` / `getUserContext`
- `cost-tracker.ts` / `costHook.ts` — 费用与用量追踪
- `history.ts` — 命令历史
- `ink.ts` / `main.tsx` / `replLauncher.tsx` / `dialogLaunchers.tsx` — TUI 启动
- `setup.ts` — 一次性初始化
- `projectOnboardingState.ts` — 项目首次接入流程
- `interactiveHelpers.tsx` — 交互辅助

**src/ 主要子目录**：
- `tools/` — **43 个工具**（Bash / FileRead / FileEdit / Grep / Task* / TodoWrite / WebFetch / MCP* / Skill / AskUserQuestion / EnterPlanMode …），每工具一目录
- `commands/` — **101 个斜杠命令**（config / compact / review / bughunter / mcp / hooks / plugin / resume / rewind / session …）
- `services/` — `api/`（Claude API client）、`analytics/`（遥测+GrowthBook）、`mcp/`、`lsp/`、`oauth/`、`compact/`、`remoteManagedSettings/`、`settingsSync/`、`policyLimits/`、`tools/`、`SessionMemory/`、`AgentSummary/`、voice 相关
- `state/` — AppState、store、selectors
- `hooks/` — 40+ React hook（useCanUseTool / useCommandQueue / useIDEIntegration …）
- `components/` — Ink/React UI 组件（App、Message*、*Dialog、ModelPicker、HelpV2 …）
- `screens/` — 整屏 UI 状态
- `query/` — Query 配置、依赖、stopHooks、tokenBudget
- `coordinator/` — 多代理协调器
- `assistant/` — assistant session 历史
- `bootstrap/` — 启动期全局状态（session id 等）
- `schemas/` — zod schema
- `plugins/` — 内建插件 + `bundled/`
- `skills/` — 内建技能 + `bundled/`
- `remote/` — 远程会话管理、WebSocket
- `server/` — 直连会话、方向连接管理
- `memdir/` — CLAUDE.md / 项目记忆加载
- `migrations/` — 版本迁移
- `ink/` — Ink 渲染定制
- `keybindings/` — 键位配置
- `outputStyles/` — 输出样式
- `upstreamproxy/` — 上游代理
- `vim/` — Vim 键位
- `voice/` — 语音模式（push-to-talk）
- `native-ts/` — 原生 TS 辅助
- `constants/` — 常量（oauth / product / xml …）
- `context/` — 上下文（通知等）
- `types/` — 类型
- `utils/` — 工具函数（启动 profiler、keychain 预取、settings/mdm、secureStorage …）

## 常用命令

```bash
npm run prepare-src   # src/ → build-src/ 并做 feature()/MACRO 变换
npm run check         # prepare-src + tsc --noEmit（类型检查，读码时最好跑一次）
npm run build         # prepare-src + esbuild 打包（"尽力而为"，见 QUICKSTART.md）
npm start             # node dist/cli.js （需要先 build 成功）

# 定位模块：
rg -l 'feature\(' src/ | head         # 找 feature gate
rg 'from .bun:bundle.' src/            # 所有 Bun intrinsic 引用
rg 'export function query' src/query.ts  # 入口函数
```

## 读码路线（建议，详见 notes/ROADMAP.md）

1. **文档热身**：`README_CN.md` → `docs/zh/02-隐藏功能与模型代号.md` → `docs/zh/04-远程控制与紧急开关.md`
2. **入口骨架**：`main.tsx` → `entrypoints/cli.tsx` → `replLauncher.tsx` → `query.ts` → `QueryEngine.ts`
3. **工具系统**：`Tool.ts` → `tools.ts` → `tools/BashTool/` / `tools/FileReadTool/` / `tools/AgentTool/`
4. **命令系统**：`commands.ts` → `commands/config/` / `commands/compact/` / `commands/hooks/`
5. **状态与 UI**：`state/AppState.tsx` → `components/App.tsx` → `hooks/useCanUseTool.tsx`
6. **服务层**：`services/api/claude.ts` → `services/mcp/` → `services/analytics/growthbook.ts`
7. **高级话题**：`coordinator/` + `tasks/` + `remote/` + `skills/` + `plugins/`

## 笔记与进度

- 所有学习输出请写到 `notes/`：
  - `notes/README.md` — 笔记索引
  - `notes/ROADMAP.md` — 阅读路线（可勾选）
  - `notes/MODULE-MAP.md` — 模块功能地图
  - `notes/GLOSSARY.md` — 术语与代号表
  - `notes/PROGRESS.md` — 学习进度（SessionStart 钩子会读取）
  - `notes/QUESTIONS.md` — 边读边记的待解问题
- SessionStart 钩子会在每次 Claude Code 启动时打印 `notes/PROGRESS.md` 的「下一步」区段。

## 给 Claude 助手的指令

在协助我学习本项目时：
- **不要编辑 `src/`、`vendor/`、`stubs/`、`scripts/`** 下的文件，那是只读研究对象。
- 笔记输出一律写入 `notes/`，保持短小、面向 WHY（为什么这样设计）而不是 WHAT（复述代码）。
- 引用代码用 `path:line` 格式。
- 遇到"找不到模块"的报错，**先对照 `README_CN.md` 的 108 个缺失模块表**——多半是被 feature gate 的内部模块，不要徒劳寻找。
- 默认中文回答；代码中的英文标识符、官方术语、代号（Capybara/Tengu/Fennec/Numbat 等）保留原文。
- 探索超过 3 次 grep/read 的问题，用 `Agent(Explore)` 子代理。
