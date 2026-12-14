# homebrew-solomd

This fork installs [SoloMD](https://solomd.app) from its [official GitHub releases](https://github.com/zhitongblog/solomd/releases). The universal macOS app runs on Apple Silicon and Intel Macs.

## Install

If you previously tapped `zhitongblog/solomd` and have no casks installed from it, run `brew untap zhitongblog/solomd` to avoid duplicate cask names.

```bash
brew tap darylz/solomd
brew trust --cask darylz/solomd/solomd
brew install --cask darylz/solomd/solomd
```

Older Homebrew versions without `brew trust` can skip that step. If you already have an identical copy of SoloMD in Applications, replace the install command with `brew install --cask --adopt darylz/solomd/solomd`.

## Upgrade

```bash
brew update
brew upgrade --cask darylz/solomd/solomd
```

A daily job that runs `brew update` and `brew upgrade` also covers this cask.

## How updates work

When Homebrew loads the cask, it queries [SoloMD's latest stable release](https://api.github.com/repos/zhitongblog/solomd/releases/latest). The cask uses the numeric release version and GitHub's SHA-256 digest for the matching universal DMG. Homebrew compares versions and verifies the download. This works with regular and greedy upgrades, without a scheduled workflow or a tap commit for each release.

The cask caches release metadata for five minutes in `~/Library/Caches/darylz.homebrew-solomd/latest.json`. This avoids repeated API requests and survives clearing Homebrew's download cache. To refresh immediately, remove that file and run `brew info --cask darylz/solomd/solomd`.

If GitHub is unreachable, rate-limited, or missing the expected DMG or digest, the cask warns and uses the last valid response. It rejects versions older than the installed one. Without usable metadata it cannot resolve a download. A first install needs access to GitHub.

## Other platforms

- **Windows / Linux:** [github.com/zhitongblog/solomd/releases](https://github.com/zhitongblog/solomd/releases)
- **iPad:** [App Store](https://apps.apple.com/app/solomd/id6762498874)
- **One-line installer (mac/linux):** `curl -fsSL https://solomd.app/install.sh | bash`

## License

This tap is MIT-licensed (same as SoloMD itself). Cask metadata only — the dmg artifacts live in the SoloMD release page.
