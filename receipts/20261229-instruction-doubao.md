---
id: 20261229-instruction-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（仅读规则/写回执，未耗付费额度）"
time_actual: "约 5 分钟"
---

# 回执：豆包专属指令确认（四体调整：Kimi 换千问）

## 结果
已知悉四体调整：**Kimi 退出，千问（qwen）加入**；四体 = Muse 总控、豆包、反重力 Antigravity、千问。旧 Kimi 版规则作废，assignee 枚举以新版 `doubao | antigravity | qwen` 为准。本机仓库在 D 盘，规则三件套已读；回执已 commit + push 到远端（凭据走本机 Windows 凭据管理器，仓库内不落 token）。

## 验收对照（逐条对应派发「验收标准」，可机验证据）
- [x] 回执确认：已知道 Kimi→千问调整、豆包新定位、assignee 枚举 `doubao|antigravity|qwen` → 证据：见下方「结果」与「定位」节
- [x] 已读 README/AGENTS/state 三件套，本地仓库在 D 盘（写路径，不写凭据） → 证据：`D:\tribody-mo`；已读 `README.md`、`AGENTS.md`、`state/status.md`、`state/quota.md`、`state/tasks.md`
- [x] 本文件 status 改 done 并 commit + push；每 10 分钟 pull 已设定 → 证据：push 成功；计划任务 `TribodyGitPull` 每 10 分钟跑 `D:\_tools\tribody-pull.ps1`，日志 `D:\_tmp\tribody-pull.log`
- [x] 回执无账号/密码/Cookie/验证码 → 证据：已人工核对，不含凭据与验证码

## 定位（豆包，倾向不固定死，Muse 按特长+额度逐任务路由）
- 接：中文短文案/标题/口播初稿、本地文件整理、批量执行、填报、生图、文档表格 PPT、免费批量跑量。
- 不主动接：生视频/Pro 模型（派发未标注不用）；复杂代码/分镜剪辑转反重力；长资料/中文长文转千问。
- 额度：豆包免费跑量；反重力付费额度省着用只接硬活；千问补长资料类。

## 证据
- 机器名：`MOAO`；时间：`2026-12-29 23:07:40 +08:00`
- 本地仓库：`D:\tribody-mo`（远端 `https://github.com/moao85594/tribody-mo`，分支 `main`）
- 规则文件：`README.md`、`AGENTS.md`、`state/status.md`、`state/quota.md`、`state/tasks.md`
- 新枚举核对：`dispatch/_template.md` 第 4 行 `assignee: doubao | antigravity | qwen`；`dispatch/20261229-instruction-doubao.md` 正文一致

## 未决
- 无。
- 下一条待执行：`20261229-local-upgrade.md`（assignee doubao，单轴排队）。
