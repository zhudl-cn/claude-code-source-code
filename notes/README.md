# 学习笔记索引

本目录是你的私人学习工作区。**所有笔记都放这里**，不要污染 `src/`。

## 文件

| 文件 | 用途 | 你应该做什么 |
|------|------|------------|
| [`ROADMAP.md`](ROADMAP.md) | 7 阶段阅读路线（可勾选） | 按顺序推进，勾掉完成项 |
| [`MODULE-MAP.md`](MODULE-MAP.md) | 全部顶层模块的职责地图 | 每读完一块，补充 1-2 句「关键发现」 |
| [`GLOSSARY.md`](GLOSSARY.md) | 代号、feature flag、内部术语 | 遇到生词随手记 |
| [`PROGRESS.md`](PROGRESS.md) | 学习进度 + 下一步 | 每次结束 session 前更新"下一步"区段 |
| [`QUESTIONS.md`](QUESTIONS.md) | 未解答的问题清单 | 想到就记，回答后标 ✅ |

> SessionStart 钩子会自动读 `PROGRESS.md` 的「## 下一步」区段并注入 Claude 的上下文——**这是保持跨会话连续性的核心机制**，请认真维护。

## 笔记写作建议

1. **以问题驱动**：每打开一个文件前，写下 1-2 个想搞清楚的问题，读完再回答。
2. **WHY > WHAT**：不要抄代码；写「为什么这样设计」「当时替代方案是什么」「有什么约束」。
3. **定位用 `file:line` 格式**：方便跳转与回看。
4. **留下"去处"**：每篇笔记结尾写「下一步要看的 3 个文件」。
5. **双链**：在 ROADMAP 勾掉阶段时，链接到你新产生的笔记。

## 辅助命令

```bash
# 基于路径生成短摘要（让 Claude 帮你写）
# —— 在 Claude Code 里直接问：
#   "帮我读 src/Tool.ts，按 WHY 格式写一份摘要到 notes/Tool.md"

# 全仓搜关键词
rg -n 'feature\(' src/ | head -20

# 查 108 个缺失模块之一
grep -A1 'DAEMON' ../README_CN.md
```
