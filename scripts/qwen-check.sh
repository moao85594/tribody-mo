#!/bin/bash
# 千问省额度派发检查：pull --rebase origin main + 查 assignee: qwen 且 status: pending。
# 有 pending 写旗标 D:\tribody-mo\work\qwen-pending.flag（千问 AI 定时任务见旗标才执行）；
# 无 pending 删除旗标并安静退出。纯脚本，不唤醒 AI，不烧额度。
export PATH="/usr/bin:/bin:/mingw64/bin:$PATH"
REPO="/d/tribody-mo"
FLAG="$REPO/work/qwen-pending.flag"
LOG="$REPO/work/qwen-check.log"
mkdir -p "$REPO/work"
cd "$REPO" || exit 1
{
  echo "=== $(date '+%F %T') host=$(hostname) ==="
  git -c rebase.autoStash=true pull --rebase origin main 2>&1 || { echo "pull失败，重试一次"; git -c rebase.autoStash=true pull --rebase origin main 2>&1; }
  PENDING=$(for f in dispatch/*.md; do
    grep -q 'assignee: qwen' "$f" 2>/dev/null && grep -q 'status: pending' "$f" 2>/dev/null && echo "$f"
  done)
  if [ -n "$PENDING" ]; then
    { echo "$(date '+%F %T')"; echo "$PENDING"; } > "$FLAG"
    echo "--- qwen pending（已写旗标） ---"; echo "$PENDING"
  else
    rm -f "$FLAG"
    echo "--- 无 qwen pending，旗标已清 ---"
  fi
  echo "--- end ---"
} >> "$LOG" 2>&1
