# David Feng's Homebrew tap

## zig-cache

[zig-cache](https://github.com/davidxifeng/zig-build-cache) manages disk space for Zig's local build caches. The formula installs a universal executable for Apple Silicon and Intel on macOS 14 or later. Homebrew also installs Zig.

```sh
brew install davidxifeng/tap/zig-cache
zig-cache doctor .
```

In a Zig project, use `zig-cache build` and `zig-cache build test`. To continue using `zig build` in the current zsh session, run `eval "$(zig-cache init zsh)"`. See the [usage guide](https://github.com/davidxifeng/zig-build-cache#readme) for cache adoption and cleanup.

### Upgrade or remove

```sh
brew update
brew upgrade davidxifeng/tap/zig-cache
brew test davidxifeng/tap/zig-cache
```

If the reported version stays the same, check `type -a zig-cache` for an older binary earlier in PATH. Use `$(brew --prefix)/bin/zig-cache` in project shims to follow Homebrew upgrades.

```sh
brew uninstall zig-cache
brew untap davidxifeng/tap
```

Uninstalling leaves your build caches intact.

### Updating the formula

Run `scripts/homebrew.sh` in the [source repository](https://github.com/davidxifeng/zig-build-cache). Publish the resulting universal archive and its checksum with the matching version tag. Copy `dist/zig-cache.rb` from the same packaging run to `Formula/zig-cache.rb` here. Each formula pins the release asset's SHA-256 checksum.
