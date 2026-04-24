# 术语表 · Claude Code 内部语汇

> 遇到生词随手补。标注「来源」便于回查。

## 动物代号（模型 / 版本）

| 代号 | 对应 | 来源 |
|------|------|------|
| **Capybara** | v8 主代号 | `docs/zh/02` |
| **Tengu** | 早期代号（天狗） | `docs/zh/02` |
| **Fennec** | Opus 4.6 | `docs/zh/02` |
| **Numbat** | 下一代主力（袋食蚁兽） | `docs/zh/02`, `docs/zh/05` |
| **KAIROS** | 完全自主代理模式（心跳 `<tick>` + PR 订阅） | `docs/zh/05` |

## Bun 编译期概念

| 术语 | 解释 |
|------|------|
| `feature('FLAG')` | Bun intrinsic，编译期求值为 `true`/`false`，配合 DCE 消除死代码。stub 里永远 `false`。|
| `MACRO.X` | `--define` 注入的常量（如 `MACRO.VERSION`）。脚本用字符串替换近似。|
| `bun:bundle` | Bun 提供的编译期模块，源里 `import { feature } from 'bun:bundle'`。|
| `bun:ffi` | FFI 绑定，用于原生代理。已 stub。|
| **DCE** | Dead Code Elimination。Bun 对 `feature('X')` 分支做的消除。|
| **Feature gate** | 被 `feature()` 包裹的代码段，只在启用 flag 时保留。108 个缺失模块全在这里面。|

## 运行期概念

| 术语 | 解释 |
|------|------|
| **ToolUseContext** | Tool 执行上下文（`Tool.ts`），携带 abort signal、权限回调、session 等 |
| **CanUseToolFn** | 权限判定函数签名 |
| **Tools (复数)** | 所有可用工具的注册表类型 |
| **StopHook** | 停止条件钩子，决定 query 何时结束（`src/query/stopHooks.ts`）|
| **Managed Settings** | 受企业管理的配置，每小时轮询一次（`services/remoteManagedSettings/`）|
| **Killswitch** | 远程紧急开关（6+ 个，可拒绝=退出）|
| **GrowthBook** | 远程 feature flag 系统（`services/analytics/growthbook.ts`）|
| **MDM** | Mobile Device Management，macOS plutil / Windows reg query |
| **Undercover Mode** | 卧底模式；Anthropic 员工在公开仓剥离 AI 归属（见 `docs/zh/03`）|
| **Effort** | "努力等级"，见 `commands/effort`（低/中/高）|
| **Fast mode** | `/fast` 切换，Opus 4.6 更快输出（见主 system prompt）|
| **Plan mode** | 只读规划模式（`EnterPlanModeTool`）|
| **Coordinator** | 多代理协调器（`src/coordinator/`）|
| **Compact** | 上下文压缩（`/compact` + `services/compact/`）|
| **Rewind** | 回滚到上一个 checkpoint（`/rewind`）|

## 隐藏 / 有趣命令

| 命令 | 用途 |
|------|------|
| `/btw` | 隐藏命令（见 `docs/zh/02`）|
| `/stickers` | 贴纸（同上）|
| `/ant-trace` | 内部追踪 |
| `/good-claude` | 行为自评 |
| `/heapdump` | 堆转储 |
| `/ctx_viz` | 上下文可视化 |
| `/bughunter` | Bug 狩猎代理 |
| `/break-cache` | 强制破缓存 |

## 缺失模块速记（108 个，详见 `README_CN.md`）

按 feature gate 归类：
- `DAEMON`、`PROACTIVE`、`CONTEXT_COLLAPSE`、`EXPERIMENTAL_SKILL_SEARCH`
- `KAIROS`、`VOICE_MODE` 的大部分实现
- `BRIDGE_ASSISTANT`、`ANT_*`（内部分析工具）
- 部分 `remote/` 子模块

读码遇到 `Could not resolve 'xxx'`，**先查这张表**。
