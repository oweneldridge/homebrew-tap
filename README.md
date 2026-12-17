# Homebrew Tap

Homebrew formulae and casks for [Linnet](https://linnet.md/) and Owen Eldridge's projects.

## Linnet

### Desktop App (macOS, Apple Silicon & Intel)

```sh
brew install --cask oweneldridge/tap/linnet
```

> **Note:** Linnet is currently an unsigned alpha build. On first launch, right-click `Linnet.app` and choose **Open**, or run:
> ```sh
> xattr -dr com.apple.quarantine /Applications/Linnet.app
> ```

### CLI (macOS & Linux)

```sh
brew install oweneldridge/tap/linnet
```

Or tap once and install either package directly:

```sh
brew tap oweneldridge/tap
brew install --cask linnet
brew install linnet
```
