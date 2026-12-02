# DouwanTech Homebrew Tap

Official public Homebrew tap for **DouwanTech** macOS apps and developer tools.

```sh
brew tap douwantech/tap
```

## Available Casks

| Cask | Category | Description | License | Install |
|---|---|---|---|---|
| **BoltDisplay** | macOS App | Turn an idle Mac into a 5K wired external display and studio peripheral ([boltdisplay.com](https://boltdisplay.com/)) | Commercial | `brew install --cask douwantech/tap/boltdisplay` |
| **BoltClip** | macOS App | Fast offline macOS menu bar clipboard history manager with Vision image OCR ([douwantech/boltclip](https://github.com/douwantech/boltclip)) | MIT | `brew install --cask douwantech/tap/boltclip` |
| **ship** | Developer CLI | iOS & macOS release and notarization CLI built on `asc` with guardrails ([douwantech/ship](https://github.com/douwantech/ship)) | Open Source | `brew install --cask douwantech/tap/ship` |

All distributed macOS apps and binaries are signed with DouwanTech's Developer ID certificate and notarized by Apple.

## 安全与发版注意点

- **本仓库为公开仓库，只存放 Cask / Formula 描述文件**（版本号、公开下载直链、SHA-256 等公开信息），**绝不提交** `.env`、`.p12`、`.p8`、私钥、密码或任何凭据文件。
- **所有签名与公证密钥**（Developer ID `.p12` 及密码、App Store Connect API Key `.p8` / Issuer ID / Key ID、写本仓库用的 `HOMEBREW_TAP_DEPLOY_KEY` 私钥）只放在各自源码仓库的受保护加密 Secret（如 GitHub Actions `release` environment）或本机 `chmod 600` 的私有目录中；本仓库仅配置对应的 Deploy Key **公钥**。
- **macOS 产物要求**：通过 Cask 分发的 `.dmg` / `.pkg` / 二进制须经 Developer ID 签名（开启 Hardened Runtime 与时间戳）并完成苹果公证；同一版本 URL 对应的产物发布后不要覆盖，以免破坏 SHA-256 校验。
