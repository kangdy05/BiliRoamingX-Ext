# BiliRoamingX-Ext (Bilibili 9.16.1 / BiliRoamingX v1.28.2)

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

基于 [BiliRoamingX](https://github.com/BiliRoamingX/BiliRoamingX)（PreBuild `v1.28.2` / 哔哩哔哩 `9.16.1`）构建的免 Root 扩展源码、Smali/原生补丁与开发文档，遵循 **GNU General Public License v3.0 (GPL-3.0)** 开源协议。

## 核心扩展功能

| 编号 | 功能 | 状态 |
|---|---|---|
| 1 | **视频流多线程传输加速**：本地 HTTP/1.1 并发 Range 滑窗代理，突破单连接 ~1 MB/s 限流，流畅播放 4K（不影响原生离线缓存） | ✅ 已实测可用 |
| 2 | **恢复外部视频下载器调用**：覆盖 SuperMenu / Unite 详情页 / OGV 番剧 / Story 竖屏四入口，支持 Seal (`com.junkfood.seal`)、YTDLnis 等 | ✅ 已实测可用 |
| 3 | **字幕翻译接入 AI API**：复用内置 `AISettingsFragment`，50 行分批 3 并发翻译，支持 `<think>` 清洗、400/422 降级与多语种自动选择 | ✅ 已实测可用 |
| 4 | **大会员每月 5B 币券自动充电**：启动延迟检测并自动领取/向指定 UID 充电 5B 币，严格校验 `coupon_balance >= 5.0` 绝不扣普通 B 币 | 🧪 单测已过，待到账实测 |
| Fix | **修复重签名后进入首页约 5 秒静默闪退**：精准移除 `libbiliroamingx.so` 中 `0xf014` 线程的 `5.743s nanosleep + exit_group(0)`，保留全部正常原生能力 | ✅ 已实测修复 |

## 文档导航

- [01_源码包架构与功能分区介绍.md](docs/01_源码包架构与功能分区介绍.md) — 架构设计、功能模块、配置键、`kofua.*` R8 混淆符号映射与构建流程
- [02_开发日志.md](docs/02_开发日志.md) — 工程开发记录、DEX 65535 溢出处理、5 秒闪退逆向排查全过程与后续升级迁移清单
- [03_漫游各分区详细指南.md](docs/03_漫游各分区详细指南.md) — 基于 9.16.1 / 漫游 X 1.28.2 全量 XML 解析的各分区与隐藏功能详细使用指南

## 预编译安装包

请前往本仓库 **[Releases](../../releases)** 页面下载已签名的 `哔哩哔哩_9.16.1_修改版.apk`（与官方/原预构建包签名不同，首次安装需先卸载原版，无需 Root）。

## 一键复现构建

```bash
SRC_APK=/path/to/哔哩哔哩_9.16.1.apk \
KEYSTORE=/path/to/your.ks \
KS_PASS=your_password \
OUT_APK=./out/哔哩哔哩_9.16.1_修改版.apk \
bash scripts/build.sh
```

> 若希望同时运行 `ExtFeaturesSelfTest.java`，可将 `org.json`（如 `libandroid-json-java` 或 `org.json:json`）放入 `ext-test/json.jar`。

## 开源协议与致谢

- 本项目源码、补丁与文档基于并延续上游 [BiliRoamingX/BiliRoamingX](https://github.com/BiliRoamingX/BiliRoamingX) 的 **GNU GPL-3.0** 协议发布，详见 [LICENSE](LICENSE)。
- 仅供个人学习与研究交流使用，请勿用于任何商业或违规用途。
