# 模块地图

> 每读完一块，在 "关键发现" 里补 1-2 句（带 `file:line`）。
> 不要抄代码；写**为什么这样设计**、**有什么副作用**、**和谁耦合**。

## 顶层文件

| 文件 | 职责 | 关键发现 |
|------|------|---------|
| `src/main.tsx` | 入口；在 import 前触发 keychain / MDM 预取以省 ~65ms | |
| `src/entrypoints/cli.tsx` | commander 子命令定义（login/logout/mcp/...） | |
| `src/entrypoints/init.ts` | 遥测、运行时初始化 | |
| `src/entrypoints/sdk/` | Agent SDK 对外 schema/types | |
| `src/setup.ts` | 一次性 setup（权限、onboarding 触发） | |
| `src/replLauncher.tsx` | REPL 启动入口 | |
| `src/dialogLaunchers.tsx` | 各类模态对话框的启动器 | |
| `src/interactiveHelpers.tsx` | 交互辅助 | |
| `src/query.ts` | `query()` 对外入口，会话循环 | |
| `src/QueryEngine.ts` | 流式多轮调用引擎核心 | |
| `src/Tool.ts` | Tool 类型 & `ToolUseContext` | |
| `src/tools.ts` | 工具注册 / 分发 | |
| `src/Task.ts` + `src/tasks.ts` | 子代理 (Task) 抽象 | |
| `src/commands.ts` | 斜杠命令调度 | |
| `src/context.ts` | `getSystemContext` / `getUserContext` | |
| `src/cost-tracker.ts` + `costHook.ts` | 费用与 usage 追踪 | |
| `src/history.ts` | 命令历史（上下箭头） | |
| `src/ink.ts` | Ink 渲染定制 | |
| `src/projectOnboardingState.ts` | 项目首次接入流程 | |

## src/ 子目录

| 目录 | 内容 | 关键发现 |
|------|------|---------|
| `tools/` | 43 个工具，每工具一文件夹 | |
| `commands/` | 101 个斜杠命令 | |
| `services/api/` | Claude API 客户端、retry、logging、bootstrap | |
| `services/analytics/` | 遥测 + GrowthBook | |
| `services/mcp/` | MCP 协议集成 | |
| `services/lsp/` | LSP 桥接 | |
| `services/compact/` | 上下文压缩 | |
| `services/oauth/` | OAuth 流程 | |
| `services/remoteManagedSettings/` | managed settings 轮询 + killswitch | |
| `services/policyLimits/` | 策略与配额 | |
| `services/settingsSync/` + `teamMemorySync/` | 云端设置 / 记忆同步 | |
| `services/AgentSummary/` · `MagicDocs/` · `PromptSuggestion/` · `SessionMemory/` | 高级辅助服务 | |
| `services/autoDream/` | 自动 Dream 模式 | |
| `services/extractMemories/` | 记忆提取 | |
| `services/tools/` | 工具相关服务 | |
| `services/notifier.ts` | 系统通知 | |
| `services/voice*.ts` · `voice.ts` | 语音相关 | |
| `state/` | AppState / store / selectors / onChange | |
| `hooks/` | 40+ React hook（权限、历史、IDE、剪贴板等） | |
| `hooks/notifs/` | 通知 hook | |
| `hooks/toolPermission/` | 工具权限 hook | |
| `components/` | Ink/React UI 组件 | |
| `components/HelpV2/` · `LogoV2/` · `LspRecommendation/` · `ManagedSettingsSecurityDialog/` · `HighlightedCode/` | 重要复合组件 | |
| `screens/` | 整屏 UI | |
| `query/` | config · deps · stopHooks · tokenBudget | |
| `coordinator/` | 多代理协调器 | |
| `assistant/sessionHistory.ts` | assistant 会话历史 | |
| `bootstrap/state.ts` | 启动期全局状态 | |
| `schemas/` | zod schema | |
| `plugins/` + `plugins/bundled/` | 插件系统与内建插件 | |
| `skills/` + `skills/bundled/` | Skill 系统与内建 skill | |
| `remote/` | 远程会话 WebSocket + 权限桥 | |
| `server/` | 直连会话管理 | |
| `memdir/` | CLAUDE.md / 项目记忆加载 | |
| `migrations/` | 版本迁移 | |
| `ink/` | Ink 渲染定制 | |
| `keybindings/` | 键位系统 | |
| `outputStyles/` | 输出样式 | |
| `upstreamproxy/` | 上游代理（`bun:ffi` 相关） | |
| `vim/` | Vim 键位 | |
| `voice/` | 语音模式（push-to-talk） | |
| `native-ts/` | 原生 TS 辅助 | |
| `constants/` | 常量（oauth/product/xml/...） | |
| `context/notifications.ts` | 通知上下文 | |
| `types/` | 类型 | |
| `utils/` | 启动 profiler、keychain 预取、settings/mdm、secureStorage 等 | |
| `buddy/` · `bridge/` · `moreright/` · `cli/handlers/` · `cli/transports/` | 外围或替代管道 | |

## 43 个工具速查（`src/tools/`）

| 工具 | 归类 | 备注 |
|------|------|------|
| BashTool | Shell | 同步执行 + run_in_background |
| PowerShellTool | Shell | Windows |
| FileReadTool · FileEditTool · FileWriteTool · NotebookEditTool | 文件 | |
| GlobTool · GrepTool · LSPTool | 检索 | |
| WebFetchTool · WebSearchTool | 网络 | |
| TaskCreateTool · TaskGetTool · TaskListTool · TaskOutputTool · TaskStopTool · TaskUpdateTool | 异步任务 | 与 `src/tasks/` 协作 |
| AgentTool | 子代理 | |
| TodoWriteTool | 任务列表 | |
| AskUserQuestionTool | 交互 | |
| EnterPlanModeTool · ExitPlanModeTool | Plan 模式 | |
| EnterWorktreeTool · ExitWorktreeTool | worktree 隔离 | |
| BriefTool · ConfigTool | 元命令桥 | |
| SkillTool · ToolSearchTool | Skill + 延迟工具 | |
| MCPTool · McpAuthTool · ListMcpResourcesTool · ReadMcpResourceTool | MCP 协议 | |
| REPLTool · SleepTool · SyntheticOutputTool | 特殊 | |
| RemoteTriggerTool · ScheduleCronTool · SendMessageTool | 远程/调度/通信 | |
| TeamCreateTool · TeamDeleteTool | 团队 | |

## 101 个命令（`src/commands/`）挑读清单

从这里面挑 10 个读就够：

**必读**：`config`、`compact`、`hooks`、`mcp`、`model`、`plan`、`permissions`、`session`、`resume`、`review`

**高价值**：`agents`、`plugin`、`skills`、`rewind`、`remote-setup`、`issue`、`autofix-pr`、`bughunter`、`feedback`

**有趣**：`btw`（隐藏）、`good-claude`、`effort`、`fast`、`desktop`、`mobile`、`chrome`

**底层**：`backfill-sessions`、`oauth-refresh`、`break-cache`、`heapdump`、`doctor`、`ctx_viz`
