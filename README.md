# homebrew-spot

The Homebrew tap for [spot](https://github.com/boopdotpng/spot), a small Spotify player for the
terminal on Apple Silicon Macs, with a command line and the ⌥Space launcher.

```
brew tap boopdotpng/spot
brew install --cask spot
```

`--cask` matters: Homebrew has an unrelated `spot` formula. `brew upgrade --cask spot` updates spot
and the launcher together, and restarts a running player on the new build.

The cask is updated by `release.sh` in the spot repo. The builds are signed with a Developer ID and
notarized by Apple.
