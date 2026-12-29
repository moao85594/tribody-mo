---
id: YYYYMMDD-HHMM-slug
mode: solo         # solo | roundtable | critic | pipeline | split | swarm（见下「协作模式」）
assignee: doubao   # doubao | antigravity | qwen。按特长+额度逐任务选，不固定分工。默认倾向文案初稿→豆包/执行→豆包·千问/长资料·中文长文→千问/分镜剪辑·代码→反重力；批量/日常/中文短文案→豆包免费，代码/视频拆分镜→反重力硬活
participants: []   # 非 solo 时列全参与者及各自段/子任务，如 [doubao:初稿, qwen:审核]
generator: doubao  # 生成/执行者（muse | doubao | antigravity | qwen）
reviewer: muse     # 审核/验收者，必须 ≠ generator（生成审核不同人）；默认 Hub Muse 验收
route_reason: ""   # 为什么派他：特长匹配/额度/排队情况
quota_estimate: "" # 预估额度消耗：免费 | 低 | 中 | 高 + 说明（反重力付费额度省着用，只接硬活）
quota_limit: ""    # 额度上限（硬顶）：如 反重力≤低/豆包免费不限；超限立即停并回执 blocked，不硬撑
time_limit: ""     # 时间上限：如 30m / 当天 18:00 前；超时停下回执已完成部分+卡点，不无限重试
status: pending    # pending | doing | done | blocked
created_by: muse
---

# 任务标题

## 目标
一句话说清要什么结果。

## 协作模式（octo/sharednet 思想，2026-12-29 引入；只借模式不装第三方平台）
- `solo` 单人：默认。一人做完，reviewer 验收。日常小活都用这个，省额度。
- `roundtable` 圆桌：多人各出观点/方案 → Hub 汇总拍板 → 一人落笔。适合方向/选题/方案分叉；只讨论不并行产出，防重复烧额度。
- `critic` 评审：generator 产出 → reviewer（≠generator）挑错打回 → 改一轮定稿。适合文案/代码/对外内容；返工最多 2 轮，第 3 轮停下报 Hub。
- `pipeline` 流水线：分段交接，每段一人、段间写交接文件（如 千问整理资料 → 豆包成稿 → Muse 验收发布）。participants 写清顺序和每段交付物。
- `split` 拆分并行：任务拆成互不依赖的子任务并行做 → Hub 汇总合并。适合批量/多平台/多文件；子任务边界写清防撞车。
- `swarm` 群体探索：多人同题各做一版 → 按验收标准择优。最烧额度，只用于高价值选题/方案，须 Hub 批准并写死 quota_limit/time_limit。

## 输入
- 相关文件/链接/背景（不写凭据）

## 验收标准（必须可机验，不写「做好/好看」这类主观话）
- [ ] 文件/链接存在：`路径或URL`（可打开核查）
- [ ] 命令/检查通过：`具体命令或核查动作` → 期望结果（如发布成功回执链接、字数/条数、价格与页面一致）
- [ ] 内容硬指标：条数/字数/字段齐全/无禁区词，逐条可勾
- 验收人 reviewer 逐条勾选并在回执写证据；生成者自检不算验收。

## 上限与熔断
- 时间上限 time_limit、额度上限 quota_limit 任一触顶：停，保留已完成部分，回执 blocked 写清进度/已耗额度/卡点。
- 同一错误重试 ≤2 次；返工 ≤2 轮；超了停下报 Hub，不空转烧额度。

## 禁区
- 不发布未授权内容；不付款；不点短信验证码
- Cookie/账号密码/验证码等凭据不 push 本仓库、不写回执
- 本任务其他不许做的事
