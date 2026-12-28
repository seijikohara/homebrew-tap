# Homebrew tap of seijikohara

This repository contains [Homebrew](https://brew.sh) casks for macOS apps.

| Cask | App |
| --- | --- |
| `eagle-eye` | The latest release of [Eagle Eye](https://github.com/seijikohara/eagle-eye), a system monitor |
| `eagle-eye@nightly` | The latest development build of Eagle Eye |
| `kasane` | The latest release of [Kasane](https://github.com/seijikohara/kasane), a Japanese input method |
| `kasane@nightly` | The latest development build of Kasane |
| `tlack` | The latest release of [Tlack](https://github.com/seijikohara/tlack), a desktop client for Slack |
| `tlack@nightly` | The latest development build of Tlack |

To install a cask, use its full name:

```sh
brew install --cask seijikohara/tap/eagle-eye
```

Homebrew then trusts only this cask and not the whole tap.
You can install only one of the two casks of an app, because both contain the same app.

macOS blocks the first start of each app, because Apple has not notarized it.
To approve an app, read the instructions for [Eagle Eye](https://github.com/seijikohara/eagle-eye#approve-the-app), [Kasane](https://github.com/seijikohara/kasane#アプリの実行の許可) (in Japanese), or [Tlack](https://github.com/seijikohara/tlack#approve-the-app).

## Update the casks

The workflow `update.yml` runs once a day.
It writes the version and the checksum of the latest release into `eagle-eye`, `kasane`, and `tlack`.
To update the casks immediately after a release, run this command:

```sh
gh workflow run update.yml --repo seijikohara/homebrew-tap
```

GitHub disables the schedule after 60 days without activity in this repository.
To enable it again, run `gh workflow enable update.yml --repo seijikohara/homebrew-tap`.

The casks `eagle-eye@nightly`, `kasane@nightly`, and `tlack@nightly` always download the current build, so they need no update.

## Check a change

Run these commands before you commit a change:

```sh
brew style seijikohara/tap
brew audit --cask --strict --online --tap seijikohara/tap
```
