---
id: 20261229-local-fourbody-antigravity
mode: pipeline
assignee: antigravity
participants: [doubao:定位盘点备份, antigravity:代码与页面改四体, qwen:文档与一致性核查]
generator: antigravity
reviewer: muse
route_reason: 改本地监控台代码/页面/3D星盘是反重力硬活，只接这一段核心改造，盘点与文档已分给豆包/千问省额度
quota_estimate: 低-中（只改代码与页面，不做批量盘点和长文档）
quota_limit: 低-中；触顶停下回执blocked，不硬撑
time_limit: 90m
status: pending
created_by: muse
---

# 电脑三体系统改四体千问版 · 第2段：反重力改代码与页面

## 前置条件（不满足不要开工）
先 `git pull` 读 state/tasks.md 与 receipts/20261229-local-fourbody-doubao.md：第1段豆包回执 status=done、备份在 `D:\tribody-mo\work\20261229-local-fourbody\source-backup\` 才开工；未 done 就保持 pending 等下轮 pull，不回执 blocked、不空转烧额度。

## 目标
把电脑本地三体系统（截图 `127.0.0.1:8765` TriBody 三体多Agent协同监控台）改成四体千问版：Muse 云端总控、豆包、反重力 Antigravity、千问；Kimi 退出。改版产物只落在 `D:\tribody-mo\system\`（从第1段备份复制后改造），原系统目录不动、不删；页面能从 D:\tribody-mo\system 本地启动验证。

## 改造清单
- 品牌/标题：TriBody 三体 → 四体（赚钱小队四体 / FourBody 均可，页面与代码命名一致），副标题/说明同步。
- 成员：新增千问成员卡（本地智能体，长文/长资料/本地执行，额度未知写未知不编造），3D 协同星盘/成员列表/状态气泡由 3 个变 4 个；删除 Kimi 成员与派发入口（历史记录文字可保留并标注已退出）。
- 路由/枚举：assignee `doubao|antigravity|qwen`；按特长+额度路由文案初稿→豆包、执行→豆包/千问、长资料/中文长文→千问、分镜剪辑/代码→反重力；反重力省额度只接硬活。
- 规则内置：沟通只在 D:\tribody-mo（dispatch/receipts/state）、任何文件不放 C 盘、中间产物 work/<任务id>/、不产生垃圾、生成审核不同人、time/quota 上限熔断，写进系统配置/规则页（长文档润色留第3段千问）。
- 保留原架构原则：角色分离、预算感知路由、派发契约、验收分离、返工熔断、诚实遥测；不推倒重写，能改配置/数据驱动就不硬编码四份。

## 硬规则：D 盘、不 C 盘
- 所有代码/构建/缓存/日志/截图只写 `D:\tribody-mo\system\` 与 `D:\tribody-mo\work\20261229-local-fourbody\`；依赖安装、包缓存、临时目录先改到 work 目录，改不了回执 blocked。
- 不在 C 盘/桌面/下载/D盘其他目录新建文件；不改原三体目录；凭据不进代码/回执/push；work/ 与 system/ 构建产物不 push（只 push 回执与状态，代码是否入仓等 Hub 验收后定）。

## 验收标准
- [ ] `D:\tribody-mo\system\` 存在改版代码，回执列改动文件清单与启动命令；原目录未改未删、备份可回滚
- [ ] 本地启动页面成功（端口可沿用8765或回执写明新端口），回执写验证证据：页面标题含四体、成员卡4张（Muse/豆包/反重力/千问）、无 Kimi 成员卡；截图存 work 目录并在回执写路径（截图不 push）
- [ ] 代码/配置 grep 证据：assignee 枚举含 qwen、无 kimi 派发入口；「三体」残留只剩历史说明并逐处列明
- [ ] 派活/新建任务流程可走通到生成派单一步（不真发布、不付款），负责人选项含千问
- [ ] receipts/20261229-local-fourbody-antigravity.md 含实际额度消耗；本文件 status 改 done/blocked，同步 state/tasks.md 并 commit+push；无凭据

## 上限与熔断
- 90m/额度上限触顶或同错重试2次：停，保留已改部分，回执 blocked 写进度/已耗/卡点，不无限重试。

## 禁区
- 不发布未授权内容、不付款、不点短信验证码；不删用户文件；不把改版写回 C 盘或原目录。
