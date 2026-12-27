# Optikk Homebrew Tap

Homebrew tap for the [`optikk`](https://github.com/optikklabs/optikk) CLI on macOS and Linux.

## Installation

### Tap first, then install

```bash
brew tap optikklabs/tap
brew install optikklabs/tap/optikk
```

### Install directly

```bash
brew install optikklabs/tap/optikk
```

### Using Brewfile

```ruby
tap "optikklabs/tap"
brew "optikklabs/tap/optikk"
```

## Usage

```bash
brew upgrade optikklabs/tap/optikk
brew uninstall optikk
```

Shell completions for `bash`, `zsh`, and `fish` are installed automatically.

## Releases

`Formula/optikk.rb` is updated by [`.github/workflows/update-optikk-formula.yml`](.github/workflows/update-optikk-formula.yml), which verifies the release checksum manifest against its keyless Cosign v3 signature bundle before committing updated SHA-256 digests.
