---
id: 20261230-export-youtube-x-cookies-doubao
mode: solo
assignee: doubao
generator: doubao
reviewer: muse
status: blocked
quota_actual: "免费（只读排查 + GUI 观察，未耗付费额度，未用 Pro/生视频）"
quota_remaining: "免费跑量；本地无计量入口，剩余数字未知；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期；计量套餐重置时间未知）"
quota_updated_at: "2026-12-30 09:15"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 8 分钟"
---

# 回执：重新导出 YouTube / X cookie（凭据不 push）— blocked

## 总览
- **YouTube：blocked**（页面侧判断已登录，但 cookie 库被运行中的 Chrome 独占锁定，离线导出不可行）
- **X：blocked**（订阅弹窗遮挡，登录态未核实；cookie 库同被锁定，离线导出不可行）
- **抖音：未触碰**，`20261229` 那份 `douyin_ada.json` 未覆盖、未重复导出。
- 本任务 private 目录：`D:\tribody-mo\work\20261230-export-youtube-x-cookies-doubao\private\`（本轮无 JSON 产物；`work/` 已 gitignore）。回执未记录任何 cookie 值/片段/凭据。

## 验收对照（逐条）
### 1. `youtube_ada.json` — blocked（未产出）
- [ ] 文件存在 / JSON 可解析 / 条数 >0 / 域名匹配 youtube|google
- **已核实的页面侧现象（GUI 观察，非凭据）**：Chrome 主窗口内 YouTube 标签页已加载，顶部可见头像「账号菜单」、「创建」、「我」等登录后元素，Chrome 顶部账号显示 Google 会员名「岙」；判断 YouTube 处于已登录状态。
- **卡点**：
  1. 运行中的 Chrome 独占锁定 `C:\Users\Acer\AppData\Local\Google\Chrome\User Data\Default\Network\Cookies`：普通复制被拒（文件被另一进程使用），`esentutl /y` 复制返回 `-1032 J_errFileAccessDenied`，SQLite `immutable=1` 直开 `unable to open database file`。
  2. 浏览器未开 CDP 远程调试端口（9222/9223/9229/9220/9221 均关闭），无法走 DevTools Protocol 读取 cookie。
  3. 本机未安装 cookie 导出类扩展（已装扩展仅 Muse、Google Docs Offline、Adobe Acrobat、Edge 自带项），无扩展 API 可取 HttpOnly cookie。
  4. Python312 未装 Playwright，当前也无可用的自动化浏览器会话复用主 profile。
- **频道现状未核实**：账号菜单未能展开（GUI 会话进入需人工接管的等待态），频道「阿达讲AI」是否存在、频道名/handle 本轮未能确认；**未擅自建频道、未改名**。

### 2. `x_ada.json` — blocked（未产出）
- [ ] 文件存在 / JSON 可解析 / 条数 >0 / 域名匹配 x.com|twitter|twimg
- **页面侧现象**：Chrome 内「主页 / X」标签停在 `x.com/i/premium_sign_up`（终极 AI 订阅页），被订阅弹窗遮挡；侧栏登录/未登录元素未能读到，登录态本轮未能确认。
- **卡点**：与 YouTube 同——Chrome Default 与 Edge Default 的 Cookies 库均被运行中浏览器独占锁定；无 CDP、无导出扩展、无 Playwright 会话。
- **X 账号名**：未核实（不写猜测值）。

### 3. 凭据红线核查
- `git status`：本轮无新增仓库文件；`work/` 下 private 目录被 `.gitignore` 忽略，cookie 类文件未进暂存区。
- 未复制/外传任何 cookie；未点验证码、未索密码、未改账号设置、未发布任何内容、未付款。
- 只读扫描脚本与库副本在 `D:\_tmp\cookie-scan-20261230\`（任务收尾清理，不落仓库）。

## 未决与下一步（报 Hub / 老板拍板）
离线解密路线的前提是先释放文件锁，需老板授权其一：
1. **短暂关闭 Chrome/Edge（推荐）**：老板自行关闭，或明确授权豆包优雅关闭后重开（标签页可恢复）；下轮离线复制 Cookies 库 → DPAPI/前缀校验 → 导出两份 JSON 到本 private。若值前缀为 v20/v30（App-Bound）离线仍不可解，届时再报 blocked，不硬解。
2. **老板手动导出**：在 Chrome/Edge 装 cookie 导出扩展（如 Cookie-Editor），手动把 YouTube、X 两份 cookie JSON 存到本 private，豆包负责格式校验与归档。
3. **改走 D 盘专属持久 profile**：在 D 盘建独立自动化 profile，老板在该 profile 里重新登录 YouTube/X 一次，豆包驱动导出（不再读主浏览器库）。

## 额度
本次消耗：免费（只读排查 + GUI 观察，未用 Pro/生视频）；剩余免费跑量，数字未知；重置未知；来源本地无计量入口。

## 备注
- 历史对照：`20261229-export-cookies-doubao` 中 YouTube/X 两项 blocked 的卡点（运行中浏览器锁库 + 离线加密）本轮仍在，老板今早登录发生在 Chrome Default 主 profile，库同样被锁。
- 下轮唤醒前请 Hub 确认上述三条路径选哪条；选 1 需老板先关闭浏览器或授权关闭。
