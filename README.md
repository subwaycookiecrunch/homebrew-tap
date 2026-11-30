# ketodisk Homebrew tap

[ketodisk](https://github.com/subwaycookiecrunch/ketodisk) is a command-line tool that reclaims space on macOS APFS using lossless compression and file cloning.

## Install

```sh
brew install subwaycookiecrunch/tap/ketodisk
ketodisk --version
```

The tap installs a prebuilt binary for Apple Silicon or Intel. Run `ketodisk` to open the menu, or run `ketodisk scan /path/to/folder` to preview savings.

```sh
brew upgrade ketodisk
brew uninstall ketodisk
```

The binaries and checksums come from [ketodisk releases](https://github.com/subwaycookiecrunch/ketodisk/releases). This tap pins the SHA-256 checksum for each architecture.
