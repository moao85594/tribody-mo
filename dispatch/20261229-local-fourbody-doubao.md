---
id: 20261229-local-fourbody-doubao
mode: pipeline
assignee: doubao
participants: [doubao:定位盘点备份, antigravity:代码与页面改四体, qwen:文档与一致性核查]
generator: doubao
reviewer: muse
route_reason: 本地文件定位/盘点/批量复制是豆包免费强项，先摸清电脑上三体系统在哪、有什么，再交反重力改代码，不烧付费额度
quota_estimate: 免费
quota_limit: 免费；不用生视频/Pro模型
time_limit: 60m
status: pending
created_by: muse
---

# 电脑三体系统改四体千问版 · 第1段：豆包定位盘点备份

## 目标
老板原话（2026-12-29 23:23）：「让他们把电脑上的我的这个三体系统文件改成四体系统」。截图为本地页面 `127.0.0.1:8765`「TriBody 三体 多Agent协同监控台」，成员卡只有 Muse/豆包/反重力。本段只做定位、盘点、备份，为第2段反重力改代码、第3段千问改文档做准备。本派发 supersedes 旧 `20261229-local-upgrade` 的执行入口：旧派发不要再单独执行，避免重复改同一套文件；回执里注明已按本流水线接管。

## 输入
- 先 `git pull`，读 README.md、AGENTS.md、state/quota.md、state/tasks.md，以仓库最新四体规则为准；开始前更新 state/tasks.md 本行进度并 push。
- 四体 = Muse 云端总控、豆包、反重力 Antigravity、千问；Kimi 已退出。assignee 枚举 `doubao|antigravity|qwen`。
- 定位线索：本机 8765 端口监听进程的命令行/工作目录、浏览器页面标题 TriBody、D 盘含 TriBody/三体/8765 的目录与启动脚本。C 盘只许只读定位（看进程/快捷方式指向），不许在 C 盘新建/修改/缓存任何文件。

## 硬规则：D 盘、不 C 盘、一个文件夹
- 所有新建/复制/备份/日志/截图只写 `D:\tribody-mo\work\20261229-local-fourbody\`；沟通文件只写 dispatch/receipts/state。
- 不在 C 盘、桌面、下载、文档、D 盘其他目录新建文件；原三体系统目录只读盘点，本段不直接改它、不删它。
- 工具默认写 C 盘（缓存/临时/输出）先改到上述 work 目录，改不了回执 blocked，不许先写 C 盘再搬。
- 凭据/Cookie/密码/验证码不复制进备份、不 push、不写回执；盘点时发现此类文件只记文件名跳过内容。

## 验收标准
- [ ] 回执写明三体系统源目录完整路径、启动方式（命令/脚本/端口8765对应进程）、主要文件清单（页面/代码/配置/文档分类，含大小或行数概况）
- [ ] 源文件已备份复制到 `D:\tribody-mo\work\20261229-local-fourbody\source-backup\`（排除 node_modules/缓存/日志/凭据文件，排除项在回执列明），原目录未改未删
- [ ] 回执列明现系统里「三体/TriBody/Kimi/成员名单/assignee枚举」出现位置清单（文件路径+大致行号或关键词计数），供第2/3段逐处改
- [ ] 回执写明源目录所在盘符；若在 C 盘或 D:\tribody-mo 之外，明确写后续改版只在 D:\tribody-mo 内进行、原目录不动，等老板决定是否迁移/停用旧版
- [ ] receipts/20261229-local-fourbody-doubao.md 回执含实际额度消耗；本文件 status 改 done/blocked，同步 state/tasks.md 并 commit+push；无凭据

## 上限与熔断
- 60m 或同错重试2次触顶：停，保留已盘点部分，回执 blocked 写卡点。找不到系统回执 blocked 并列找过的位置，不瞎建目录冒充。

## 禁区
- 不发布、不付款、不点短信验证码；不删用户文件；不改原系统文件（本段只读+备份）；不自行改派。
