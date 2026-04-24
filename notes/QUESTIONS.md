# 未解答问题

> 读码时冒出的问题都写这里，回答后在前面加 ✅ 并附解答位置。
> 分两级：**核心问题**（系统设计）与 **细节问题**（某段代码为啥）。

## 核心问题

- [ ] Query 引擎如何处理工具并行调用？是顺序 await 还是有真正的并行？
- [ ] 43 个 tool 的权限模型统一在哪里？每个 tool 自己决定，还是中央 policy？
- [ ] `feature()` flag 列表完整定义在哪？有没有运行时覆盖？
- [ ] managed settings 轮询失败时如何降级？是保留旧值还是禁用功能？
- [ ] GrowthBook 与 managed settings 谁优先级更高？冲突时怎么办？
- [ ] 子代理 (Task) 的生命周期和主 query 怎么交叉？共享哪些 state？
- [ ] 上下文压缩（compact）的触发条件是 token 预算还是显式命令？两者如何协作？
- [ ] 远程会话（remote/）与本地 query 的区别在哪？协议边界在哪一层？
- [ ] Skill 与 Plugin 的区别是什么？为什么并存？
- [ ] CLAUDE.md（memdir）的加载时机？每次 query 都重新读吗？

## 细节问题

- [ ] `main.tsx` 为什么要在 import 前启动 MDM 和 keychain 预取？节省多少 ms？
- [ ] `stubs/bun-bundle.ts` 永远返回 `false`，会不会导致任何意外启用的分支？
- [ ] `scripts/transform.mjs` 对 `MACRO.X` 做字符串替换，哪些 "边缘情况" 会漏？
- [ ] `cli.js` 12MB，dist/cli.js（本地 build）有多大？差距来自哪？
- [ ] `tools/AgentTool` 和顶层 `Task.ts` 在语义上有区别吗？
- [ ] `components/App.tsx` 是唯一根组件吗？还是 screens/ 下每个是独立根？

## 已解答 ✅

（示例格式）
- ✅ 为什么 package.json 没有运行时 deps？
  - 答：整个应用被打进 `cli.js`；发布时不依赖 `node_modules` 跑。`src/` 的 import 只在我们本地 build 时有意义。
  - 位置：`package.json:10-14`、`QUICKSTART.md`
