#!/usr/bin/env bash
# SessionStart hook for Claude Code v2.1.88 学习项目
# 在每次会话启动 / 恢复时，打印学习进度与下一步建议。
# 输出会作为 additionalContext 注入到 Claude 的系统提示里。
set -euo pipefail

PROGRESS_FILE="notes/PROGRESS.md"
ROADMAP_FILE="notes/ROADMAP.md"

emit_context() {
  local payload
  payload=$(cat)
  # Hook JSON 输出：hookSpecificOutput.additionalContext
  node -e '
    let buf = "";
    process.stdin.on("data", d => buf += d);
    process.stdin.on("end", () => {
      const out = {
        hookSpecificOutput: {
          hookEventName: "SessionStart",
          additionalContext: buf
        }
      };
      process.stdout.write(JSON.stringify(out));
    });
  ' <<< "$payload"
}

{
  echo "## 📚 Claude Code 源码学习进度"
  echo ""

  if [[ -f "$PROGRESS_FILE" ]]; then
    # 只截取 "## 下一步" 到下一个 H2 之前的内容
    awk '
      /^## 下一步/ { capture=1; print; next }
      capture && /^## / { capture=0 }
      capture { print }
    ' "$PROGRESS_FILE"
    echo ""
    echo "_（完整进度见 \`$PROGRESS_FILE\`）_"
  else
    echo "尚未初始化 \`$PROGRESS_FILE\`。按 notes/ROADMAP.md 的第 1 阶段开始。"
  fi

  echo ""
  echo "---"
  echo "📍 路线图：\`$ROADMAP_FILE\` · 模块地图：\`notes/MODULE-MAP.md\` · 术语：\`notes/GLOSSARY.md\`"
  echo "⚠️  只读学习模式：\`src/\` / \`vendor/\` / \`stubs/\` / \`scripts/\` 禁止编辑。"
} | emit_context
