# Rhyvo's Homebrew tap

[Ferry](https://github.com/rhyvo/Ferry), the free Mac app for Windows games, as a Homebrew cask.

```bash
brew install --cask rhyvo/tap/ferry
```

If Homebrew asks you to trust the tap first, run `brew trust rhyvo/tap`, then the command again.

It installs the latest release: the Apple silicon build, or the Intel beta on an Intel Mac. Ferry updates itself after that. To remove it, `brew uninstall --cask ferry`; `--zap` also deletes Ferry's games, environments and settings.
