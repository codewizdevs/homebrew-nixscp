# Homebrew tap for NixSCP

[NixSCP](https://nixscp.com) is a free, open-source SFTP, SCP, FTP/FTPS, WebDAV and Amazon S3 client
with the WinSCP interface, for macOS (Apple Silicon and Intel, macOS 12 or newer), Linux, Windows and Android.

## Install

```bash
brew install --cask --no-quarantine codewizdevs/nixscp/nixscp
```

The full name `codewizdevs/nixscp/nixscp` adds this tap and, since Homebrew 6 requires trust for third-party taps,
trusts just this cask. If you prefer to tap first, run `brew tap codewizdevs/nixscp` and then
`brew trust --cask codewizdevs/nixscp/nixscp` before `brew install --cask --no-quarantine nixscp`.

The cask installs `NixSCP.app` into Applications and puts the `nixscp` and `nixscp-cli` commands on your `PATH`.

The app is not notarized by Apple yet. The `--no-quarantine` flag lets it start without the
"cannot be opened" dialog. If you install without it, right-click NixSCP in Applications and choose
**Open**, then **Open** again, or run `xattr -dr com.apple.quarantine /Applications/NixSCP.app`.

## Upgrade and remove

```bash
brew upgrade --cask nixscp
brew uninstall --cask nixscp        # keeps your settings
brew uninstall --cask --zap nixscp  # also removes ~/Library/Application Support/NixSCP
```

## How the cask is updated

A workflow in this repository checks the [NixSCP releases](https://github.com/codewizdevs/nixscp/releases)
every six hours and updates the version and checksum. Every change is tested on a macOS runner:
`brew style`, `brew audit`, a real install, and a start of both command-line programs.

Source code and issues: https://github.com/codewizdevs/nixscp
