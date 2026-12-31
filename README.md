# Homebrew Tap

Personal Homebrew tap for my projects.

## Usage

```bash
brew tap ddupg/ddupg
brew install artix
```

## Available Formulae

| Name | Description |
| ---- | ----------- |
| [artix](https://github.com/ddupg/artix) | Developer workspace disk cleanup TUI with Git/worktree awareness |

## Ooblo Cask

The first [Ooblo release](https://github.com/ddupg/ooblo/releases) creates
`Casks/ooblo.rb` after a successful installation check. Once published, install
it with `brew install --cask ddupg/ddupg/ooblo`.

To retry an update, run **update ooblo cask** on `main` with the published tag
(e.g. `v0.1.0`). Repeating a successful update leaves the Cask unchanged.

## Rummio Cask

Install [Rummio](https://github.com/ddupg/rummio) on Apple Silicon with
`brew install --cask ddupg/ddupg/rummio`. The app is ad hoc signed and not notarized.

Rummio triggers **Update Rummio Cask** after publishing a release. Run it
manually on `main` with a tag such as `v0.1.0` to retry. It installs the DMG
with Homebrew and verifies the app before updating the tap.
