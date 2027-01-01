# Atro Homebrew tap

Installs [Atro Device Security](https://atro.com/) on a Mac with Homebrew.

```sh
brew install --cask atro-tech/tap/atro
```

Atro checks the security settings on your Mac and fixes what is wrong.

- The cask installs Atro's own signed and notarized installer from `updates.atro.com`.
- Atro updates itself after that.
- To remove Atro: `brew uninstall --cask atro`

## How the cask stays current

Atro's release process writes `Casks/atro.rb` with every Mac release, so the cask always names the newest installer. Do not edit the cask by hand: the next release overwrites it.

The newest version and its checksum are also published at `https://updates.atro.com/download/latest.json`, under `mac-installer`.

## Requirements

- macOS 13 (Ventura) or later
- An administrator password, for the installer
