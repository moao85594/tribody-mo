---
id: 20261229-refine-doubao
mode: pipeline
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（只读规则+盘点需求+写文案初稿，未耗付费额度）"
quota_remaining: "免费跑量；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:17"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 10 分钟"
---

# 回执：四体完善指令 · 第 1 段（指令漏洞清单 + 需求盘点 + 页面文案，豆包）

## 1. 指令完善清单（只提建议，不改 AGENTS/README 正文，等 Muse 汇总老板确认后合并）
| # | 漏洞 / 不清处 | 建议补充条款 |
|---|---|---|
| 1 | `work/<任务id>/` 子目录未约定：凭据备份、源码备份、截图分别放哪 | 约定 `work/<任务id>/` 下：`private/`（凭据/登录态，不外发）、`source-backup/`（只读备份）、`shots/`（截图）；任务结束清理中间垃圾，只留交付物与回执证据 |
| 2 | 多人同时改 `state/quota.md`、`state/tasks.md` 的合并规则未写死 | 先 `git pull --rebase`；只追加/改自己那行；他人行不替改；冲突解不开回执 blocked，不强推不覆盖 |
| 3 | 免费成员 quota 字段写法无示例（`remaining/reset` 写什么） | 模板补示例：免费成员 `quota_remaining: 免费跑量`、`quota_reset: —（免费，无重置周期）`、`quota_source: 未知` |
| 4 | 派发被 supersedes（如 local-upgrade → local-fourbody）在 tasks.md 怎么标 | 状态写 `done（supersedes <新派发id>）`，回执指向新流水线回执，避免重复改同一套文件 |
| 5 | 凭据文件在 work/ 下的留存与销毁 | `private/` 凭据等老板本人取走；成员不用任何渠道外发；任务结束不删老板凭据，只清临时脚本/截图 |
| 6 | 仓库外只读盘点对象（如 E 盘三体系统）的改版约束 | AGENTS 补一条：仓库外系统目录只读盘点+备份，原目录不动；改版只在 `D:\tribody-mo` 内进行，是否迁移/停用等老板决定 |
| 7 | 高优先派发插队规则未写进 tasks.md | `priority: high` 派发排 pending 队首，做完回到常规队列；紧急插队在更新记录注明 |

## 2. 网页监控台需求盘点（字段对照表）
数据来源只认仓库内：`state/tasks.md`、`state/quota.md`、`state/status.md`、`dispatch/`、`receipts/`。

| 页面展示字段 | 成员 | 状态 | 当前任务/进度 | 额度剩余/重置 | 最近回执 | 派发队列 |
|---|---|---|---|---|---|---|
| 来源字段 | `tasks.md` 执行者列 | `tasks.md` 状态列（done/doing/pending/blocked/cancelled） | `tasks.md` 进度列 + 任务列 | `quota.md` 剩余/重置/更新时间/备注 | `receipts/` 下最新同名回执文件 | `dispatch/` 中 `status: pending` 且 assignee 为本成员 |
| 取值示例 | 豆包 / 反重力 / 千问 / Muse | 空闲 / 干活中 / 排队 / 阻塞 / 完成 | 任务 id + 一句话进度 + 开始时间 | 百分比/免费/未知 + 重置倒计时 | 回执文件名 + 时间 | 待办任务 id + 优先级 |
| 备注 | 成员卡 4 张：Muse 总控、豆包、反重力、千问；Kimi 已退出不显示 | 状态词映射见第 3 节 | 链接跳回执文件 | 低额度标红 ⚠️；未知不编造 | 无回执显示「—」 | 队列只排自己 assignee |

## 3. 页面文案初稿（手机端短文案优先，供第 2 段反重力实现）
### 标题 / 品牌
- 桌面端：「四体协同监工台」
- 手机端：「四体在线」
- 副标题：「Muse 总控 · 豆包 · 反重力 · 千问 · 实时进度与额度」

### 成员卡文案
| 成员 | 角色短文案 | 副标 |
|---|---|---|
| Muse | 总控 · 派单验收 | 云端中枢 |
| 豆包 | 执行 · 文案初稿 | 免费跑量 |
| 反重力 | 顾问 · 硬活 | 分镜/代码/剪辑 |
| 千问 | 长文 · 资料整理 | 本地智能体 |

### 状态词（统一一套，页面/接口/回执一致）
- `idle` 空闲 ｜ `running` 干活中 ｜ `queued` 排队 ｜ `blocked` 阻塞 ｜ `done` 完成
- 阻塞副标：卡点一句话 + 等谁处理；低额度角标：「⚠️低额度」

### 空态 / 按钮
- 队列为空：「当前没有待办，排队中」
- 阻塞卡片：「卡在：<卡点> · 等 Hub 处理」
- 最近回执空：「暂无回执」
- 按钮：「查看回执」「刷新」（刷新走纯脚本/本地读取，不做 AI 轮询）

## 4. 仓库外文件盘点（沿用规则回执，不擅自删）
- 同 `20261229-c-drive-rule-doubao.md` / `folder-rule-doubao.md` 所列：`D:\_tools\`、`D:\_tmp\`、`D:\阿达讲AI\_system\auth\`、`E:\TriBody-Agents\`；C 盘仅只读发现 `AppData\Local\OpenAI\Codex` 残留，列路径等指示。

## 5. 开源参考
- 本地原版即 `E:\TriBody-Agents`（开源 AFangTeam/TriBody-Agents 克隆）；第 2 段实现时借鉴其监控台布局（额度环/任务看板/光流日志），改造为四体千问版，不直接安装未审查代码、不复制凭据。

## 验收对照
- [x] 指令完善清单（漏洞+建议条款）→ 第 1 节
- [x] 字段对照表（展示字段/来源/取值）→ 第 2 节
- [x] 页面文案初稿（标题/成员卡/状态词/空态）→ 第 3 节
- [x] 无凭据、无 C 盘新文件；未改规则正文 → 本回执仅提建议

## 未决
- 第 2 段网页实现（手机/电脑可开、实时看谁干活）等 Hub 派给反重力；第 3 段文档核查等千问。
