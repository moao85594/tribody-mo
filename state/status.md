# 四体状态（原三体）

- 2026-12-29 10:50 分工更新（用户确认）：Muse=Hub 中枢；豆包=主力执行体（电脑本地版能碰本地文件、免费额度优先跑量：本地文件/批量执行/发布操作，不管文案）；反重力 Antigravity=文案+硬活执行体（本地软件，内用 Gemini 模型，付费已充值：文案标题口播正文+代码/视频/脚本；Gemini 本身不能跑本地活）
- 路由：文案→反重力、执行→豆包、代码/视频硬活→反重力；派发标注 assignee(doubao/antigravity)+验收标准+禁区；电脑关机派发排队，开机 pull 执行；本地每 10 分钟 pull
- 仓库 https://github.com/moao85594/tribody-mo 已建成 push（2026-12-29），本次更新 README/AGENTS/模板/状态 + 新增豆包 ping 派发
- Hub(Muse)：在线，云端运营自媒体/RelaySIM
- 主力执行体(豆包)：未接入，待 clone 仓库跑 dispatch/20261229-doubao-ping.md 回执
- 文案+硬活执行体(反重力 Antigravity)：未接入，待 clone 仓库跑 dispatch/20261229-antigravity-ping.md 回执（原 20261229-0842-ping 的 Gemini 表述已作废删除）
- 2026-12-29 10:52 纠正（用户确认）：Gemini 不能跑本地活，能跑的是反重力 Antigravity，Gemini 只是其中模型；assignee 枚举改为 doubao|antigravity
- 2026-12-29 按特长细化（联网核实）：豆包电脑版=授权操作本地文件/应用/浏览器、中文文档表格PPT、生图生视频、批量整理、填报表单、定时任务，分配本地整理/文案标题口播/文档表格PPT/批量杂活/国内素材初稿，生视频与Pro模型耗额度派发须标注；反重力=Google桌面AI指挥中心内用Gemini付费额度、多Agent并行/代码工程/CLI自动化/看视频拆分镜调度外部工具出片（不直接生成视频），分配代码调试脚本/视频拆分镜调度/长文工程，只接硬活；Muse=云端7x24长期记忆定时任务浏览器连接器，分配中枢派发验收/手机入口/四平台每日发布/每日简报/RelaySIM填单停付款前/邀请码。路由：豆包免费先行→反重力硬活→Muse云端常驻。README/AGENTS已同步写清特长、分配、不用它干什么
- 2026-12-29 11:18 用户纠正分工：**文案交给反重力、执行交给豆包**（此前豆包写文案的表述作废）。反重力=文案（标题/口播/正文/长文）+代码/视频硬活；豆包=主力执行（本地文件/批量执行/发布操作等）；Muse=中枢派发验收。路由：文案→antigravity，执行→doubao。README/AGENTS/status/派发模板/两个 ping 已同步。
- 2026-12-29 11:19 用户定新规则：**把擅长的事交给擅长的人，不要固定某一个事情**。Muse 按特长+额度逐任务路由，派发写明理由+预估额度消耗。默认倾向文案→反重力、执行→豆包，可调整。特长参考：豆包中文语感/本地文件/免费跑量/生图，反重力长文结构/代码/视频拆分镜/多Agent并行，Muse云端常驻/派发验收/定时/浏览器。
- 2026-12-29 11:19 额度规则：**反重力有额度且用得很快，省着用，只接硬活（长文/代码/视频拆分镜）；批量/日常/中文短文案优先豆包免费跑**；派发标注预估额度消耗，回执写实际消耗。README/AGENTS/status/模板/两个 ping 已同步。
- 2026-12-29 11:23 用户决定：**三体变四体，加入 Kimi**。四体=Muse中枢、豆包、反重力、Kimi。不固定分工、按特长+额度路由；Kimi特长超长上下文/中文长文/长资料整理，补反重力额度（反重力只接硬活：代码/视频拆分镜/长文结构）；assignee枚举加 kimi（doubao|antigravity|kimi）。新增 dispatch/20261229-kimi-ping.md，待 Kimi clone 跑 ping 回执确认本地文件/git 能力。README/AGENTS/status/模板/三个 ping 已同步。
- 2026-12-29 11:24 用户追加：本地电脑已建三体系统，派豆包（免费执行）改四体并与 GitHub 同步，新增 dispatch/20261229-local-upgrade.md；四体同步额度状态和运行中任务，新增 state/quota.md（各agent额度/剩余/重置时间，回执更新）和 state/tasks.md（谁在跑什么/进度/开始时间），AGENTS写明每次派发/回执同步更新这两文件，pull时先看避免重复派发和超额度。
- 2026-12-29 22:39 老板决定：**Kimi 换千问**。Kimi 聊天版非本地智能体、开放平台收费，退出四体不再派发，kimi-ping 作废 cancelled；千问为第四体本地智能体执行，assignee=qwen，长文/长资料/本地执行补反重力额度，额度与本地文件/git 能力待 qwen-ping 回执确认。
- 2026-12-29 22:59 老板要求按擅长重新调整并给每个 agent 不同指令：Muse 云端总控（拆单派发/验收/汇报）、豆包文案初稿免费跑量、反重力分镜剪辑代码硬活省额度、千问长文长资料本地执行。专属指令已写入 dispatch/20261229-instruction-doubao.md、20261229-instruction-antigravity.md、20261229-instruction-qwen.md，待各成员 pull 后回执确认。
- 2026-12-29 23:08 反重力 Antigravity（MOAO）已安装 Git 2.56.1.windows.2，完成 D:\tribody-mo 正式 git clone（基线 71a9c87），并完成 dispatch/20261229-antigravity-ping.md 回执（receipts/20261229-antigravity-ping.md）；待本机 GitHub 认证后 push 及后续确认 20261229-instruction-antigravity.md。
- 2026-12-29 23:17 老板定文件夹与垃圾规则：所有沟通只在 D:\\tribody-mo 一个文件夹内（dispatch/receipts/state），三位共用不各自 clone；不在桌面/C盘/下载/文档/D盘其他目录产生垃圾，中间文件只放 D:\\tribody-mo\\work\\<任务id>\\ 并在任务结束清理，work/ 不 push；AGENTS/README/.gitignore 已更新，三份 folder-rule 确认派发待回执。
- 2026-12-29 23:21 老板定 C 盘禁令：豆包/反重力/千问任何新建/下载/缓存/临时/日志/截图/脚本/交付物都不要放 C 盘，只放 D:\\tribody-mo（中间产物 work/<任务id>/）；工具默认写 C 盘须先改目录，改不了回执 blocked；仓库外路径须老板明确例外。三份 c-drive-rule 确认派发待回执。
