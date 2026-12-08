# 哔哩哔哩 9.22.0（BiliRoamingX v1.28.7）扩展源码包

本仓库/源码包包含针对 `Bili-v9.22.0-x1.28.7@bb_show.apk`（哔哩哔哩 9.22.0 + BiliRoamingX PreBuild `v1.28.7`，免 Root 可用）新增的 **5 项扩展功能**、原生库 `libbiliroamingx.so` 反重签静默退出修复补丁、JVM 自动化自测用例及一键复现构建脚本。

> 遵循上游 BiliRoamingX 的 **GNU General Public License v3.0 (GPL-3.0)** 协议开源。

## 包含的 5 项扩展功能

1. **视频流多线程传输加速**（`MultiThreadStreamProxy` + `MultiThreadStreamHook`）
   - 本地 `127.0.0.1` HTTP/1.1 滑动窗口并发 Range 代理（默认 6 线程 / 512 KB 分片），仅作用于在线流式播放（`download == 0`），突破单连接 ~1 MB/s 限流，并保留原直链作为备用回退。
2. **恢复外部视频下载器调用**（`ExternalDownloaderHook`）
   - 恢复 SuperMenu、统一视频详情页菜单、番剧 OGV 下载、Story 竖屏下载 4 个入口的拦截调用（默认 Seal `com.junkfood.seal`，支持每次弹窗二选一或直接拉起）。
3. **AI API 字幕分批并发翻译**（`AiSubtitleHook`）
   - 解锁漫游 X 内置 `AISettingsFragment`（DeepSeek / OpenAI / Gemini / 自定义 OpenAI 兼容接口），在「翻译服务提供商」中加入 **AI API**，升级为 50 行/批、3 并发翻译，支持 `<think>` 清洗、`response_format` HTTP 400/422 自动降级及英/日/韩等多语种自动识别。
4. **大会员每月 5B 币到账自动充电**（`AutoChargeManager`）
   - 主进程启动延时自动领取并检测每月 5B 币券，严格校验 `vipStatus == 1 && coupon_balance >= 5.0`（绝不消耗普通付费 B 币）及周期幂等去重后自动向指定 UID 充电 5B 币，支持一键充给自己与手动测试。
5. **AI 字幕本地空降（空降助手去中心化防停服兜底）**（`AiSponsorBlockHook`）✨ **9.22.0 新增**
   - 保留漫游 X 1.28.7 原生切换的 Re:BilibiliSponsorBlock 主备服务器（`bsb.prts.cc` / `bsb.mugendaimewtype.com`）与状态检测；
   - 当社区空降服务器无分段、超时、停服或用户切换为「仅使用 AI 识别」时，自动读取视频 CC / 官方 `ai-zh` 字幕（优先捕获 `SubtitleViewReply`，兜底走 WBI 签名 `/x/player/wbi/v2`），结合视频标题上下文调用已配置的 AI API 保守识别「恰饭口播 / 无偿推广 / 三连提醒」时间轴，校验防误伤后直接注入漫游 X 原生空降助手进度条与跳过器；
   - 内置 **「输入 BV 号立即测试 AI 恰饭识别」** 调试工具与本地 AI 片段投票保护。

## 配套文档

- [01_源码包架构与功能分区介绍.md](docs/01_源码包架构与功能分区介绍.md) — 目录树、整体架构、7 大 Java 模块、17 个 Smali Hook 点、`kofua.*` 符号对照表与构建说明
- [02_开发日志.md](docs/02_开发日志.md) — 9.16.1 → 9.22.0 全流程开发记录、BilibiliSponsorBlock 停服应对与 AI 兜底设计、原生库反重签退出逆向及升级避坑总结
- [03_漫游各分区详细指南.md](docs/03_漫游各分区详细指南.md) — 漫游 X 1.28.7 全部分区、Re:BSB 主备节点与国内加速镜像、隐藏分区解锁与 5 项扩展功能详细使用指南

## 快速复现构建

```bash
SRC_APK=/path/to/Bili-v9.22.0-x1.28.7@bb_show.apk \
KEYSTORE=/path/to/your.ks \
KS_PASS=your_password \
OUT_APK=/path/to/哔哩哔哩_9.22.0_修改版.apk \
bash scripts/build.sh
```

> 若不传 `KEYSTORE`，脚本将产出未签名但已 `zipalign -p 4` 对齐的 APK，可自行使用 `apksigner`（仅启用 v2+v3 签名）签名。
