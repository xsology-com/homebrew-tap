# homebrew-tap

Personal Homebrew tap for [Xio](https://github.com/tblair/Xio), a fast, minimalistic, keyboard-driven image viewer for macOS — a shared tap for all of this account's apps.

```
brew tap tblair/tap
brew install --cask Xio
```

Both repositories are private:

- **Tapping** works through your regular GitHub git credentials (this machine: `gh` as git credential helper).
- **The download** is authenticated at install time by a small download strategy in `Casks/xio.rb` that resolves the release asset through the GitHub API using your `HOMEBREW_GITHUB_API_TOKEN`, `gh` CLI credential, or keychain credential — whichever is available.
- **Version tracking**: on every `vX.Y.Z` tag, Xio's release workflow computes the DMG's sha256 and commits the updated `Casks/xio.rb` here, so the cask always tracks the latest dotted-triple release. (Cask tokens are lowercase per Homebrew's required convention; `brew install --cask Xio` resolves case-insensitively.)

## Renamed from Peek (SYN-48)

The app was previously distributed here as the `peek` cask. It was replaced
by `xio` — the old cask is gone. On a machine that still has it installed:

```
brew uninstall --cask peek
```

then install `xio` normally. The old cask's downloader pointed at the
tblair/Peek repo, which no longer produces new releases.

Note: the DMG is unsigned for now — Gatekeeper may require right-click → Open on first launch.
