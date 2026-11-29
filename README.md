# homebrew-spot

The Homebrew tap for [spot](https://github.com/boopdotpng/spot), a small Spotify player for the
terminal on Apple Silicon Macs, with a command line and the ⌥Space launcher.

```
brew tap boopdotpng/spot
brew trust boopdotpng/spot
brew install --cask spot
```

`brew trust` is Homebrew's step for a tap that isn't its own: it won't load the cask without it.
`brew install --cask boopdotpng/spot/spot` taps, trusts and installs in one line.

`--cask` matters: Homebrew has an unrelated `spot` formula. `brew upgrade --cask spot` updates spot
and the launcher together, and restarts a running player on the new build.

The cask is updated by `release.sh` in the spot repo. The builds are signed with a Developer ID and
notarized by Apple.
