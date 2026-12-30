---
id: 20261230-export-youtube-x-cookies-doubao
mode: solo
assignee: doubao
participants: []
generator: doubao
reviewer: muse
route_reason: "本地浏览器/文件操作是豆包特长且免费跑量；反重力剩17%低于20%底线只接硬活、千问已没额度，均不派。老板2026-12-30 09:00说网页版登录好了，昨晚export-cookies的YouTube/X两项blocked可重试。"
quota_estimate: "免费（豆包免费档，不用Pro/生视频）"
quota_limit: "豆包免费不限；不用Pro模型/生视频，触计量底线停接回执blocked不充值"
time_limit: "30m"
status: blocked
created_by: muse
---

# 网页版已登录：重新导出 YouTube / X cookie（抖音不重复导）

## 老板原意（完整传达，不缩水）
老板 2026-12-30 09:00 说：「网页版登录好了」。背景：昨晚 `20261229-export-cookies-doubao` 只导成了抖音（77 条，存 `D:\tribody-mo\work\20261229-export-cookies-doubao\private\douyin_ada.json`，未 push，等老板本人把文件发给 Muse 导入）；YouTube 登录态在 Chrome 但浏览器加密离线导不出、X 未确认登录，两项 blocked。今早老板追问 YouTube 和 X 怎么办、自己该怎么导入，Muse 说明后老板回复网页版登录好了——即 YouTube/X 网页版现已在老板电脑浏览器登录，派豆包重新导出这两份 cookie，导好后老板同样把文件发给 Muse 导入，之后 YouTube/X 才能在 Muse 侧接入运营（阿达讲AI五平台）。

## 目标
导出两份登录 cookie 文件到 D 盘 private：
1. `youtube_ada.json`（YouTube 登录态）
2. `x_ada.json`（X 登录态）

## 具体要求
- 只存 `D:\tribody-mo\work\20261230-export-youtube-x-cookies-doubao\private\`，工具/浏览器默认下载或导出目录若在 C 盘/下载目录，先改到该 private 目录再导出；改不了该项 blocked，不许先写 C 盘再搬。禁 C 盘、只一个文件夹、不产生垃圾，中间文件只放本任务 work 目录、用完清理。
- **抖音不要重复导出**：`douyin_ada.json` 已在昨晚 private 里等老板发 Muse，本任务不碰它、不覆盖。
- YouTube：顺带确认频道「阿达讲AI」是否存在，回执写明频道名/账号名；**没频道不擅自建、不改名**，只报告现状等老板/Hub 决定。
- X：回执写明账号名（只报名字，不报凭据）。
- 校验：JSON 可解析、cookie 条数 >0、域名与平台匹配（youtube/google、x/twitter 相关域）；校验只数条数看域名，**不打印、不贴任何 cookie 值或片段**。

## 凭据红线（写死）
- cookie 是登录凭证：**绝不 push 本仓库、不写进回执内容、不贴片段、不截图**。
- 回执只报：文件名、cookie 条数、域名、文件大小、账号名（YouTube 另报频道现状），外加 `git status` 结果证明 private 文件未进仓库（work/ 已 gitignore，仍须实证）。
- 交付靠老板本人把两个文件发给 Muse，豆包不通过任何渠道外传。

## 阻塞处理
- 某平台实际未登录/登录失效/要验证码/浏览器加密仍导不出：该项 blocked 写清原因（原文报错摘要，不含凭据），其余一项照常导出，不整单停摆。
- 不点验证码、不索要/不输入密码、不改账号设置、不擅自建频道/改名。

## 验收标准（可机验）
- [ ] `youtube_ada.json`、`x_ada.json` 存在于上述 private 目录（或对应项 blocked 原因明确）
- [ ] 每份 JSON 可解析、条数 >0、域名匹配，回执有条数/域名/大小/账号名
- [ ] YouTube 频道「阿达讲AI」存在与否回执写明，未擅自建/改名
- [ ] `git status` 证明两份文件未进仓库，回执无任何 cookie 值/片段
- [ ] 抖音文件未被重复导出/覆盖
- [ ] 回执 5 个 quota 字段齐全，同批更新 `state/quota.md` 豆包行+`state/tasks.md`，commit+push

## 上限与熔断
- time_limit 30m、免费档不用 Pro/生视频；同错重试 ≤2 次，超了停下回执 blocked，不空转。
- 开始执行先把本派发 status 置 doing 并更新 tasks.md push，防重复；done/blocked 同批回执+quota+tasks 一次 push。

## 禁区
- 不发布任何内容、不付款、不点验证码、不索密码
- 凭据不 push、不写回执、不外传
- 禁 C 盘，只在 `D:\tribody-mo` 内
