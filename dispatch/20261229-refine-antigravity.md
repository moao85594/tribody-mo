---
id: 20261229-refine-antigravity
mode: pipeline
assignee: antigravity
participants: [doubao:完善指令与需求盘点, antigravity:网页实时实现, qwen:文档汇总核查]
generator: antigravity
reviewer: muse
route_reason: 网页实时监控台是代码硬活归反重力，盘点文案与文档已分给豆包/千问省额度
quota_estimate: 中（只做网页实现）
quota_limit: 中；触顶停下回执blocked
time_limit: 120m
status: pending
created_by: muse
---

# 四体完善指令 · 第2段反重力：四体网页实时监控台

老板汇总指令（2026-12-29 23:27确认）：三体改四体千问、一个文件夹 D 盘禁 C 盘、参考开源 AFangTeam/TriBody-Agents、网页端手机电脑都能打开、实时看谁在干活；成员自己完善指令把工作做好。

## 前置
先 git pull 看 receipts/20261229-refine-doubao.md 与 local-fourbody 第1/2段进度；豆包盘点未 done 可先做页面骨架，不空转。产物只落 `D:\tribody-mo\system\`（与 local-fourbody 改版同一处，不另建文件夹），原三体目录不动不删。

## 任务
1. 自我完善：重读你的 instruction/folder-rule/c-drive-rule 派发，列指令漏洞与完善条款写回执，不擅自改规则正文。
2. 参考 AFangTeam/TriBody-Agents 只读借鉴监控台架构（成员卡/额度/3D星盘/实时同步思路），改造成四体：Muse/豆包/反重力/千问 4 张成员卡+状态，Kimi 删除（历史标注已退出），assignee 枚举 doubao|antigravity|qwen。
3. 网页实时：响应式一页，手机和电脑浏览器都能打开；实时/准实时读 state/tasks.md、state/quota.md、state/status.md、dispatch/、receipts/ 显示谁在干活/排队/阻塞/最近回执/额度（未知写未知不编造）；刷新间隔可调，默认≤30秒或文件变化刷新；局域网可访问方式写清（启动命令/端口/手机访问地址获取方法），不暴露凭据、不开公网隧道未经老板确认。
4. 派活入口可走到生成派单一步（不真发布不付款），负责人含千问。
5. 本地启动验证：桌面+手机尺寸截图存 work/20261229-refine/（不 push 截图），回执写启动命令与验证证据。

## 硬规则（老板 2026-12-29 23:17/23:21/23:27 定）
- 所有沟通只在一个文件夹 `D:\tribody-mo`：派发 dispatch/、回执 receipts/、状态 state/，三位共用，不各自 clone、不在别处建沟通文件夹、不产生垃圾。
- 任何文件不要 C 盘，只放 `D:\tribody-mo`（中间产物 work/<任务id>/）；工具默认写 C 盘先改目录，改不了回执 blocked，不先写再搬。
- 参考开源 AFangTeam/TriBody-Agents（GitHub）：只读参考其架构/派发契约/监控台设计，不直接安装运行未审查代码、不复制凭据；借鉴点写进回执，改造成四体千问版。
- 不擅自发布、不付款、不点短信验证码；凭据/Cookie 绝不 push；不删用户文件；生成审核不同人，reviewer=Muse。
- 每10分钟 git pull，一次一条，开始前更新 state/tasks.md，完成写 receipts/<同名>.md（含实际额度消耗，未知写未知）+同步 state 并 commit+push；time/quota 触顶或同错重试2次停下回执 blocked。

## 验收标准
- [ ] D:\tribody-mo\system\ 网页可启动，标题含四体，4成员卡无Kimi，手机电脑尺寸均可看
- [ ] 实时状态来自 state/dispatch/receipts 真实文件，改一处状态页面能反映（回执写验证方法）
- [ ] receipts/20261229-refine-antigravity.md 含改动清单/启动命令/借鉴开源点/实际额度；status 与 state 同步 push；无凭据无C盘文件
