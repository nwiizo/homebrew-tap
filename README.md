# homebrew-tap

## [Poppo](https://github.com/nwiizo/poppo)

Install the macOS menu bar timer and its CLI together.

```sh
brew install --cask nwiizo/tap/poppo
open /Applications/Poppo.app
```

Wait for the bird in the menu bar, then run `poppo --version`. The app and CLI share an executable. This build is ad hoc signed and has no Apple notarization. If macOS blocks it, see [First launch](https://github.com/nwiizo/poppo#first-launch) or the [Japanese guide](https://github.com/nwiizo/poppo/blob/main/README_ja.md).

To upgrade from v0.1.1 or earlier, quit Poppo, run the command below and reopen the app. Starting with v0.1.2, you can enable automatic updates in Settings.

```sh
brew upgrade --cask --greedy-auto-updates nwiizo/tap/poppo
```

## cctx

Homebrew tap for cctx (brew install nwiizo/tap/cctx)
