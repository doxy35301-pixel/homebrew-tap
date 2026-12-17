# doxy35301-pixel/tap

Homebrew tap for [RemoveMacAI-free-pro](https://github.com/doxy35301-pixel/RemoveMacAI-free-pro), an unofficial fork of [RemoveMacAI](https://github.com/omlahore/RemoveMacAI) with Pro unlocked.

## Install

```sh
brew tap doxy35301-pixel/tap
brew install --cask remove-macai
```

The cask installs `RemoveMacAI.app`, links the bundled command line tool as `removemacai`, and preserves user data until you remove it with `brew uninstall --zap --cask remove-macai`.

On Homebrew 7 or later, if Homebrew refuses to load the tap, trust it first:

```sh
brew trust --cask doxy35301-pixel/tap/remove-macai
```

If the upstream CLI formula (`omlahore/tap/removemacai`) is installed, remove it first so both taps don't link the same `removemacai` command:

```sh
brew uninstall removemacai
```

## Upgrade

```sh
brew upgrade --cask remove-macai
```

## Notes

The app is ad-hoc signed and not notarized. If macOS blocks the first launch, open System Settings > Privacy & Security and click Open Anyway.

For the personal knowledge graph check, grant Full Disk Access in System Settings > Privacy & Security > Full Disk Access. After installing or upgrading, toggle RemoveMacAI off and on again because the ad-hoc signature changes.

## Uninstall

```sh
brew uninstall --cask remove-macai
brew untap doxy35301-pixel/tap
```
