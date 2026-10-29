# homebrew-Peek

Personal Homebrew tap for [Peek](https://github.com/tblair/Peek), a fast, minimalistic, keyboard-driven image viewer for macOS — a shared tap for all of this account's apps.

```
brew tap tblair/tap
brew install --cask Peek
```

Both repositories are private:

- **Tapping** works through your regular GitHub git credentials (this machine: `gh` as git credential helper).
- **The download** is authenticated at install time by a small download strategy in `Casks/Peek.rb` that resolves the release asset through the GitHub API using your `HOMEBREW_GITHUB_API_TOKEN`, `gh` CLI credential, or keychain credential — whichever is available.
- **Version tracking**: on every `vX.Y.Z` tag, Peek's release workflow computes the DMG's sha256 and commits the updated `Casks/peek.rb` here, so the cask always tracks the latest dotted-triple release. (Cask tokens are lowercase per Homebrew's required convention; `brew install --cask Peek` resolves case-insensitively.)

Note: the DMG is unsigned for now — Gatekeeper may require right-click → Open on first launch.
