# Maintainer & Security Guidelines

This repository is a **public** Homebrew tap. Follow these rules strictly on every update:

1. **Public metadata only**: Store only Homebrew `Formula/*.rb`, `Casks/*.rb`, and documentation (version numbers, public download URLs, and SHA-256 checksums). Never commit `.env`, `.p12`, `.p8`, passwords, private keys, or credentials of any kind.
2. **Secret isolation**: Signing certificates (`.p12` + password), App Store Connect API keys (`.p8`, Key ID, Issuer ID), and `HOMEBREW_TAP_DEPLOY_KEY` private keys must live strictly in each source repository's protected GitHub Actions environment secrets or a local `chmod 600` directory. This tap only holds scoped write-only deploy **public** keys.
3. **Immutable signed artifacts**: Every macOS `.dmg`, `.pkg`, or binary referenced here must be signed with Developer ID (Hardened Runtime + secure timestamp) and notarized by Apple. Never overwrite an artifact at an already-published versioned URL, as doing so breaks SHA-256 verification.
