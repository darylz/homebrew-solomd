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

## Keeping the tap current

Enable [GitHub Actions in the fork](https://github.com/darylz/homebrew-solomd/actions) and allow the workflow to push to the default branch. The **Update SoloMD** workflow checks for a newer stable release daily at 18:17 UTC. You can also run it manually from the Actions tab.

Before committing the new version and SHA-256, the workflow downloads the universal DMG and checks it against GitHub's release asset digest. If the asset is missing or the checksum differs, the workflow fails and leaves the cask unchanged.

## Other platforms

- **Windows / Linux:** [github.com/zhitongblog/solomd/releases](https://github.com/zhitongblog/solomd/releases)
- **iPad:** [App Store](https://apps.apple.com/app/solomd/id6762498874)
- **One-line installer (mac/linux):** `curl -fsSL https://solomd.app/install.sh | bash`

## License

This tap is MIT-licensed (same as SoloMD itself). Cask metadata only — the dmg artifacts live in the SoloMD release page.
