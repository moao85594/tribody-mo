#!/bin/bash
# 千问每 10 分钟同步：git pull --rebase + 列出 assignee: qwen 且 status: pending 的新派发。
# 由 Windows 计划任务 TribodyQwenPull 每 10 分钟调用；新派发的实际执行由千问会话按特长额度完成。
REPO="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$REPO/../_tribody_pull.log"
cd "$REPO" || exit 1
{
  echo "=== $(date '+%F %T') host=$(hostname) ==="
  if ! git pull --rebase 2>&1; then
    echo "pull 失败，重试一次"
    git pull --rebase 2>&1
  fi
  echo "--- pending for qwen ---"
  grep -l 'assignee: qwen' dispatch/*.md 2>/dev/null | while read -r f; do
    grep -q 'status: pending' "$f" && echo "$f"
  done
  echo "--- end ---"
} >> "$LOG" 2>&1
