---
id: YYYYMMDD-HHMM-slug
mode: solo         # 与派发一致：solo | roundtable | critic | pipeline | split | swarm
assignee: doubao   # doubao | antigravity | qwen
generator: doubao  # 生成/执行者
reviewer: muse     # 审核/验收者，必须 ≠ generator；验收结论由 reviewer 写/确认
status: done       # done | blocked
quota_actual: ""   # 本次实际消耗（未知写未知，不编造）；对照 quota_limit 是否超限。每次做完必填，免费写免费
quota_remaining: "" # 做完后剩余/状态（未知写未知；低额度/超限明确标注）
quota_reset: ""     # 重置时间（未知写未知）
quota_updated_at: "" # 更新时间 Asia/Shanghai 精确到分钟，如 2026-12-29 23:35
quota_source: ""    # 平台显示 | 估算 | 未知（估算必须标注）
time_actual: ""    # 实际耗时；对照派发 time_limit
---

# 回执：任务标题

## 结果
做了什么，一句话结论。

## 验收对照（逐条对应派发「验收标准」，可机验证据）
- [ ] 标准 1 → 证据：文件路径 / 链接 / 命令输出摘要
- [ ] 标准 2 → 证据：同上
- reviewer 结论：通过 / 打回（打回写原因和返工轮次，≤2 轮）

## 证据
- 文件路径 / 链接 / 输出摘要（不写凭据、验证码）

## 未决
- 没有就写「无」；blocked 时写清卡在哪、需要谁做什么、已完成部分在哪

## 额度实时更新（必填，与回执同批 push）
- [ ] 已更新 `state/quota.md` 自己那行（剩余/重置/更新时间/备注含任务id+消耗）+ 更新记录追加一行
- 本次消耗 / 剩余 / 重置 / 来源：一句话写清，未知写未知不编造
