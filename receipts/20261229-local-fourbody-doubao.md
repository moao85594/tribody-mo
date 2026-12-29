---
id: 20261229-local-fourbody-doubao
mode: pipeline
assignee: doubao
generator: doubao
reviewer: muse
status: done
quota_actual: "免费（只读盘点+本地备份，未耗付费额度）"
quota_remaining: "免费跑量；Pro/生视频未使用"
quota_reset: "—（免费，无重置周期）"
quota_updated_at: "2026-12-30 00:17"
quota_source: "未知（本地无平台额度查询入口，按免费状态登记）"
time_actual: "约 12 分钟"
---

# 回执：电脑三体系统改四体千问版 · 第 1 段（定位 / 盘点 / 备份，豆包）

## 结果
已定位本机 8765 端口运行的三体系统，完成只读盘点并全量备份到仓库 `work/`；原目录未改未删。旧派发 `20261229-local-upgrade` 已按本流水线接管，不再单独执行。

## 1. 源系统定位
- **源目录**：`E:\TriBody-Agents\`（盘符 **E:**，在 `D:\tribody-mo` 之外）
- **运行进程**：PID `165484`，`D:\Software\Python312\python.exe -m tribody serve --host 127.0.0.1 --port 8765`，监听 `127.0.0.1:8765`
- **页面**：`http://127.0.0.1:8765`「TriBody 三体 Agent 监工台」
- **配置**：`data/config.json` 角色仅 `hub=Muse`、`executor=豆包`、`advisor=反重力` 三成员，无千问；`project_name` 为「TriBody 三体 Agent 监工台」

## 2. 主要文件清单（盘点概况）
| 目录 | 文件数 | 代码/文本行数 | 说明 |
|---|---|---|---|
| 根目录 | 8 | — | README/AGENTS/CHANGELOG/LICENSE 等 |
| `tribody/` | 15 | 2987 | Python 核心：config/store/server/collectors/activity/antigravity/demo/agy_usage 等 |
| `web/` | 7 | 2722 | 前端页面：index.html/orbit.html/i18n.js/manifest 等 |
| `templates/` | 4 | 157 | 配置模板（含 config.example.json） |
| `scripts/` | 5 | 710 | 启动/校验脚本 |
| `docs/` | 5 | 194 | 部署/文档 |
| `data/` | 3 | 142 | config.json、AGENTS_TRIBODY.md、启动 cmd |
| `tests/` | 6 | 1263 | 测试用例 |
| `assets/` | — | 1.9 MB | 截图/视频素材（备份保留） |

## 3. 备份（验收可机验）
- **备份路径**：`D:\tribody-mo\work\20261229-local-fourbody\source-backup\`
- **核对**：源 75 个文件 / 2.38 MB，备份 75 个文件 / 2.38 MB，一一对应
- **排除项**：`.git/`、`__pycache__/`、`.agents/`、`*.pyc`、`*.log`、缓存；凭据文件全仓 grep（`.env/token/credential/cookie/secret/.key`）**0 命中**，备份未复制任何凭据
- 原目录只读盘点，未修改、未删除；备份位于仓库 `work/`（已 gitignore，不 push）

## 4. 「三体 / TriBody / Kimi / 成员名单 / assignee」出现位置清单（供第 2/3 段逐处改）
- **「三体」共 32 处、13 个文件**：
  - `data/config.json:3`（project_name）
  - `templates/config.example.json:3`
  - `tribody/config.py:45`（project_name 默认值）
  - `tribody/demo.py:80,144`
  - `web/manifest.webmanifest:2,3,4`、`web/index.html:8,10`、`web/orbit.html:8`、`web/i18n.js:180,182,203,239,276,287,347`
  - `README.md:21`、`README.zh-CN.md:5,19,35,37,39,72,73,96,97,115`
  - `scripts/verify_windows_e2e.py:125`、`scripts/verify_browser.py:142`、`docs/desktop-vm.yml:67`
- **Kimi / kimi / 千问 / qwen / assignee**：源码与配置全仓 **0 命中**；现成员名单硬编码在 `data/config.json` roles 段（hub/executor/advisor），无独立成员枚举表。
- 第 2 段反重力改代码/页面时：成员卡、角色配置、路由键、i18n 文案、manifest 名称均需改为四体（Muse/豆包/反重力/千问）；第 3 段千问核对文档一致性。

## 5. 盘符与后续约束
- 源目录在 **E 盘**（仓库外）；后续改版只在 `D:\tribody-mo` 内进行，原 `E:\TriBody-Agents\` 目录不动、不删，是否迁移/停用旧版等老板决定。
- 本阶段未改任何原系统文件；凭据未复制进备份。

## 验收对照
- [x] 回执写明源目录完整路径、启动方式、主要文件清单 → 证据：上方 1、2 节
- [x] 源文件已备份到 `work/20261229-local-fourbody/source-backup/`，排除项列明，原目录未改未删 → 证据：第 3 节
- [x] 现系统「三体/TriBody/Kimi/成员名单/assignee」出现位置清单 → 证据：第 4 节
- [x] 盘符结论与后续改版约束 → 证据：第 5 节

## 未决
- 第 2 段（代码/页面改四体）、第 3 段（文档核查）等 Hub 派发给反重力/千问；本机 8765 服务在改版前保持运行，未停止。
