# Security Policy

## Binary Signing & Verification

All macOS `.dmg` releases and binaries distributed via `douwantech/homebrew-tap` are:

- Signed with an Apple **Developer ID Application** certificate and **Apple Notarized** (verifiable with `spctl -a -vv /Applications/BoltDisplay.app`).
- Pinned by exact **SHA-256** checksum in each Cask formula and published in our machine-readable release manifest at `https://boltdisplay.com/version.json`.

## Reporting a Vulnerability

If you discover a security issue in any cask, formula, or distributed macOS release from DouwanTech, please email **support@boltdisplay.com** with reproduction details. We aim to acknowledge security reports within 48 hours and publish coordinated fixes promptly.
