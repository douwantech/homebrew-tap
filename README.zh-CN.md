# DouwanTech Homebrew Tap

[English](README.md) | [简体中文](README.zh-CN.md)

**DouwanTech** 官方公开 Homebrew Tap，包含 macOS 桌面应用与开发者命令行工具。

```sh
brew tap douwantech/tap
```

## 可安装列表

### macOS 桌面应用（Casks）

| 应用 | 简介 | 协议 | 安装命令 |
|---|---|---|---|
| **[BoltDisplay](https://boltdisplay.com/)** | 一根雷雳线把 2014–2020 款 5K iMac 或旧 Mac 变身 5K 60Hz 外接显示器（4:4:4 清晰文字 + 原机音箱/麦克风/摄像头）— [副屏教程](https://boltdisplay.com/use-imac-as-monitor/) | 商业买断（24h 试用） | `brew install --cask douwantech/tap/boltdisplay` |
| **[BoltClip](https://github.com/douwantech/boltclip)** | 极速离线 macOS 菜单栏剪贴板历史，支持 Vision 图片文字搜索 | MIT | `brew install --cask douwantech/tap/boltclip` |

### 命令行工具（Formulae）

| 工具 | 简介 | 协议 | 安装命令 |
|---|---|---|---|
| **[ship](https://github.com/douwantech/ship)** | 基于 `asc` 的 iOS / macOS 上架与公证命令行工具 | MIT | `brew install douwantech/tap/ship` |

本 Tap 分发的所有 macOS 安装包和二进制均由 DouwanTech Developer ID 证书签名并通过 Apple 公证。

## 维护与安全规范

发版规则与安全约定见 [CONTRIBUTING.md](CONTRIBUTING.md)。
