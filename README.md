# homebrew-tap

DouwanTech 公开 Homebrew tap。

```bash
brew tap douwantech/tap
brew install --cask douwantech/tap/<app>
```

## 安全与发版注意点

- **本仓库为公开仓库，只存放 Cask / Formula 描述文件**（版本号、公开下载直链、SHA-256 等公开信息），**绝不提交** `.env`、`.p12`、`.p8`、私钥、密码或任何凭据文件。
- **所有签名与公证密钥**（Developer ID `.p12` 及密码、App Store Connect API Key `.p8` / Issuer ID / Key ID、写本仓库用的 `HOMEBREW_TAP_DEPLOY_KEY` 私钥）只放在各自源码仓库的受保护加密 Secret（如 GitHub Actions `release` environment）或本机 `chmod 600` 的私有目录中；本仓库仅配置对应的 Deploy Key **公钥**。
- **macOS 产物要求**：通过 Cask 分发的 `.dmg` / `.pkg` / 二进制须经 Developer ID 签名（开启 Hardened Runtime 与时间戳）并完成苹果公证；同一版本 URL 对应的产物发布后不要覆盖，以免破坏 SHA-256 校验。
