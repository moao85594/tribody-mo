---
id: 20261229-folder-rule-qwen
mode: solo
assignee: qwen
generator: qwen
reviewer: muse
status: done
quota_actual: "未知（积分制，估算低）"
quota_remaining: "已没额度（老板 2026-12-30 00:12 报告，台账已录）；本地无查询入口，待老板确认/百炼免费接入"
quota_reset: "未知"
quota_updated_at: "2026-12-30 00:08"
quota_source: "老板报告+未知"
time_actual: "并入本批"
---

# 回执：文件夹与垃圾规则确认（千问）

## 结果
已读 AGENTS.md「文件夹与垃圾规则」，确认今后照此执行：沟通只写仓库内 dispatch/receipts/state；中间文件只放本仓库 work/<任务id>/（已被 .gitignore 排除不 push）；不在桌面/其他目录新建四体文件；操作前先 pull、只改自己相关文件、冲突不覆盖他人。

## 验收对照
- [x] 已读 AGENTS.md/README.md 新增章节 → 本轮通读
- [x] 回执确认+说明此前仓库外文件情况 → 见「证据」
- [x] 本派发 status 改 done，state/tasks.md 同步 → 同批 commit+push
- reviewer 结论：待 muse 验收

## 证据 / 此前仓库外文件说明（列路径等 Hub 指示，不擅自删）
- 千问的仓库 clone 位于千问会话工作目录下的 `tribody-mo`（D 盘，非 `D:\tribody-mo`）。原因：本智能体的会话被宿主限定只能在默认工作目录内写文件，且老板的每 10 分钟定时触发指令也指定了该路径。未新建第二套沟通文件，除该 clone 外没有其他散落的四体文件。
- 未使用桌面/下载/文档等目录；本轮临时文件为零（无截图无缓存产物）。
- 是否要求迁到 `D:\tribody-mo` 统一：等 Hub/老板指示。建议按现状豁免（迁移耗额度、无收益），条款可写「工作目录受限的成员可在自己 D 盘工作区内 clone」。

## 未决
- clone 位置豁免与否等 Hub 拍板（已在 analyze-rules 回执列为需老板拍板项）。

## 额度实时更新（必填，与回执同批 push）
- [x] 已更新 state/quota.md 千问行+更新记录
- 消耗 估算低 / 剩余 未知 / 重置 未知 / 来源 未知
