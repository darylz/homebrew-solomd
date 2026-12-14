# homebrew-solomd

This fork installs [SoloMD](https://solomd.app) from its [official GitHub releases](https://github.com/zhitongblog/solomd/releases) on macOS and Linux.

## Install

Linux requires a version of Homebrew with [AppImage support](https://docs.brew.sh/Cask-Cookbook). Use the full cask name below to install from this fork even if you also have the upstream tap.

```bash
brew tap darylz/solomd
brew trust --cask darylz/solomd/solomd
brew install --cask darylz/solomd/solomd
```

Older Homebrew versions without `brew trust` can skip that step. If you already have an identical copy of SoloMD in Applications on macOS, replace the install command with `brew install --cask --adopt darylz/solomd/solomd`.

## Launch SoloMD

| Platform | Release asset | Default installation path |
|---|---|---|
| macOS, Apple Silicon or Intel | Universal DMG | `/Applications/SoloMD.app` |
| Linux, x86-64 | `amd64.AppImage` | `~/Applications/SoloMD.AppImage` |
| Linux, ARM64 | `aarch64.AppImage` | `~/Applications/SoloMD.AppImage` |

On Linux, open SoloMD from your desktop's application menu or run `~/Applications/SoloMD.AppImage` in a terminal.

## Upgrade

```bash
brew update
brew upgrade --cask darylz/solomd/solomd
```

A daily job that runs `brew update` and `brew upgrade` also covers this cask.

## How updates work

When Homebrew loads the cask, it checks [SoloMD's latest stable release](https://github.com/zhitongblog/solomd/releases/latest) for the DMG or AppImage matching your system. Homebrew compares the release version with the installed version and verifies the download against that asset's SHA-256 digest.

The cask caches release metadata for five minutes in `~/Library/Caches/homebrew-solomd/latest.json` on macOS and `~/.cache/homebrew-solomd/latest.json` on Linux. If GitHub is unavailable or the release lacks a matching asset or checksum, the cask warns and uses the last valid response. It rejects versions older than the installed one. Without usable cached data, the lookup must succeed before Homebrew can resolve the cask.

## Other platforms

- **Windows and other Linux packages:** [github.com/zhitongblog/solomd/releases](https://github.com/zhitongblog/solomd/releases)
- **iPad:** [App Store](https://apps.apple.com/app/solomd/id6762498874)
- **One-line installer (mac/linux):** `curl -fsSL https://solomd.app/install.sh | bash`

## License

This tap is MIT-licensed (same as SoloMD itself). It contains cask metadata only. SoloMD hosts the downloads on its GitHub releases page.
