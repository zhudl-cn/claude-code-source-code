# 阅读路线图

> 7 阶段，每阶段 2-4 小时，总时长约 20 小时。
> 读完一项就把 `[ ]` 改成 `[x]`，并在下方写 1-2 句收获。

## 阶段 0 · 定位与文档热身（1h）

- [ ] 读 `README_CN.md`（尤其是 "108 个缺失模块" 与"架构概览"）
- [ ] 读 `QUICKSTART.md`，搞清 Option A/B/C 的差别
- [ ] 读 `docs/zh/02-隐藏功能与模型代号.md` — 了解 Capybara/Tengu/Fennec/Numbat
- [ ] 读 `docs/zh/04-远程控制与紧急开关.md` — 了解 GrowthBook、managed settings
- [ ] 浏览 `docs/zh/01` / `03` / `05`（略读即可）

收获：
- …

## 阶段 1 · 启动骨架（2h）

目标：回答「从 `claude` 命令敲下回车到 REPL 出现，中间发生了什么？」

- [ ] `src/main.tsx` — 入口副作用（keychain/MDM 预取）
- [ ] `src/entrypoints/cli.tsx` — commander 子命令定义
- [ ] `src/entrypoints/init.ts` — 遥测 + 运行时初始化
- [ ] `src/setup.ts` — 一次性 setup
- [ ] `src/bootstrap/state.ts` — session id、持久化开关
- [ ] `src/replLauncher.tsx` — REPL 启动
- [ ] `src/ink.tsx` / `src/ink/` — Ink 渲染定制

收获：
- …

## 阶段 2 · Query 引擎（3h）

目标：理解 `query()` 如何驱动多轮 tool-use 循环。

- [ ] `src/query.ts` — 对外入口
- [ ] `src/QueryEngine.ts` — 流式调用核心
- [ ] `src/query/config.ts` · `deps.ts` · `stopHooks.ts` · `tokenBudget.ts`
- [ ] `src/services/api/claude.ts` — Claude API 适配
- [ ] `src/cost-tracker.ts` · `src/costHook.ts`
- [ ] `src/memdir/memdir.ts` — CLAUDE.md 加载

收获：
- …

## 阶段 3 · Tool 系统（3h）

目标：「如何新增一个 tool？permission / schema / 执行流」

- [ ] `src/Tool.ts` — 类型定义、ToolUseContext
- [ ] `src/tools.ts` — 注册与分发
- [ ] `src/tools/BashTool/` — 典型同步工具
- [ ] `src/tools/FileReadTool/` — 带权限检查的只读工具
- [ ] `src/tools/AgentTool/` — 子代理工具（与 Task 结合）
- [ ] `src/tools/TaskCreateTool/` + `src/tasks.ts` + `src/Task.ts`
- [ ] `src/hooks/useCanUseTool.tsx` — 权限判定 hook
- [ ] `src/hooks/toolPermission/` — 权限实现

收获：
- …

## 阶段 4 · 命令系统 + 状态 + UI（3h）

- [ ] `src/commands.ts` — 斜杠命令调度
- [ ] 挑 5 个命令细读：`commands/config/` · `compact/` · `hooks/` · `mcp/` · `review/`
- [ ] `src/state/AppState.tsx` · `store.ts` · `selectors.ts`
- [ ] `src/components/App.tsx` — 根组件
- [ ] `src/components/Messages.tsx` · `Message.tsx` — 消息渲染
- [ ] `src/screens/` — 整屏 UI
- [ ] `src/keybindings/` — 键位系统

收获：
- …

## 阶段 5 · 服务层（3h）

- [ ] `src/services/api/` — Claude API、logging、retry、filesApi、bootstrap
- [ ] `src/services/analytics/growthbook.ts` — 远程 feature flag
- [ ] `src/services/mcp/` — MCP 协议集成
- [ ] `src/services/remoteManagedSettings/` — managed settings 轮询
- [ ] `src/services/compact/` — 上下文压缩
- [ ] `src/services/oauth/` · `src/services/policyLimits/`
- [ ] `src/services/lsp/` — LSP 桥接
- [ ] `src/services/settingsSync/` · `teamMemorySync/`

收获：
- …

## 阶段 6 · 高级话题（4h+）

按兴趣挑 2-3 个深入：

- [ ] **多代理 / Coordinator**：`src/coordinator/` + `src/tasks/` + `src/assistant/`
- [ ] **远程会话 / KAIROS**：`src/remote/` + `src/server/` + WebSocket 流
- [ ] **Skill 系统**：`src/skills/` + `src/tools/SkillTool/`
- [ ] **Plugin 系统**：`src/plugins/`
- [ ] **上下文压缩**：`src/services/compact/` + `src/services/SessionMemory/`
- [ ] **Voice Mode**：`src/voice/` + `src/services/voice.ts`
- [ ] **Undercover / 卧底模式**：对照 `docs/zh/03-卧底模式分析.md` 找源码位置
- [ ] **遥测**：`src/services/analytics/` 全套（对照 `docs/zh/01`）

收获：
- …

## 阶段 7 · 回顾与产出（2h）

- [ ] 根据笔记画一张整体架构图（draw.io / excalidraw，图文件放 `notes/arch.png`）
- [ ] 用 1500 字以内写一篇「Claude Code v2.1.88 架构总结」到 `notes/SUMMARY.md`
- [ ] 整理 `QUESTIONS.md` 里仍悬而未决的问题，尝试最后一次解答
