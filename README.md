# Atro Homebrew tap

Installs [Atro Device Security](https://atro.com/) on a Mac with Homebrew.

```sh
brew install --cask atro-tech/tap/atro
```

Atro checks the security settings on your Mac and fixes what is wrong.

- The cask installs Atro's own signed and notarized installer from `updates.atro.com`.
- Atro updates itself after that.
- To remove Atro: `brew uninstall --cask atro`

The cask file in `Casks/` is written by Atro's release process with every Mac release. The first cask arrives with Atro 1.1.
