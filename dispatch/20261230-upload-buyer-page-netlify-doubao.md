---
id: 20261230-upload-buyer-page-netlify-doubao
mode: solo
assignee: doubao
participants: []
generator: doubao
reviewer: muse
route_reason: "本地浏览器操作是豆包特长且免费；反重力剩17%低于20%底线、千问长文定位，均不派"
quota_estimate: "免费（不用Pro/生视频）"
quota_limit: "豆包免费；超限停并blocked"
time_limit: "45m"
status: pending
created_by: muse
---

# 电脑上传 RelaySIM 买家页新版到 Netlify

## 背景（老板原意完整传达）
老板 2026-12-30 10:24 确认「派豆包在电脑上传买家页」。买家页已按五模块文案改好（首屏/选卡对比/3步流程/FAQ/底部CTA，真实参数：紫卡¥351、橙卡¥410.80，价格支付逻辑小荷包与Telegram二维码未动），老板手机版 Netlify 没有手动上传入口，所以派豆包在老板电脑上传。线上旧页正常接单，链接不变。

## 输入
- 文件：仓库 `assets/relaysim-buyer.zip`（公开买家页文件，Muse已核查：zip内仅 index.html 一个文件，无cookie/密钥/凭据）
- 站点：fancy-bonbon-0f9deb，线上 https://fancy-bonbon-0f9deb.netlify.app/

## 步骤
1. 先 git pull 拿到 assets/relaysim-buyer/index.html，在 work 本任务目录把 index.html 单独打包成 relaysim-buyer.zip（zip根目录直接是index.html，不要套文件夹），核对zip内仅此一文件。
2. 用老板电脑已登录的 Netlify 进 fancy-bonbon-0f9deb 站点 → Deploys → 手动上传/拖放刚打包的 relaysim-buyer.zip 覆盖部署。不要点 Agent 页的 Publish（那是AI改版，不是本zip）。
3. 等部署 Published/Live，打开线上页核新版首屏：主标题「海外正规运营商实体 SIM 代下单」、副标题含零囤货/透明核对、选卡对比与¥351/¥410.80价格在位。
4. 回执带线上链接、部署状态、首屏核实结果截图或文字证据。

## 阻塞口径
- Netlify未登录/要密码/验证码：blocked 说明，不索密码、不点验证码，等老板本人登录。
- 上传失败重试≤2次，仍失败 blocked 写清报错。

## 纪律
- 禁C盘一文件夹：中间文件只放 D:\tribody-mo\work\20261230-upload-buyer-page-netlify-doubao\，任务结束清理。
- 凭据不push不写回执；不改站点设置/域名/权限，不删旧部署。
- 回执5个quota字段同批更新 state/quota.md 豆包行与 state/tasks.md 本行，commit+push。
- 与豆包其他pending同队列一次一条，不并行抢浏览器。

## 验收标准
- [ ] Deploys 显示新部署 Published/Live
- [ ] 线上页 https://fancy-bonbon-0f9deb.netlify.app/ 首屏为新版文案、价格¥351/¥410.80在位
- [ ] 回执含链接与状态证据，quota字段齐全
