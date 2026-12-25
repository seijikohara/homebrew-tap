# Homebrew tap of seijikohara

This repository contains [Homebrew](https://brew.sh) casks for macOS apps.

| Cask | App |
| --- | --- |
| `eagle-eye` | The latest release of [Eagle Eye](https://github.com/seijikohara/eagle-eye), a system monitor |
| `eagle-eye@nightly` | The latest development build of Eagle Eye |

To install a cask, use its full name:

```sh
brew install --cask seijikohara/tap/eagle-eye
```

Homebrew then trusts only this cask and not the whole tap.
You can install only one of the two casks of Eagle Eye, because both contain the same app.
For the first start of the app, read [Approve the app](https://github.com/seijikohara/eagle-eye#approve-the-app).

## Update the casks

The workflow `update.yml` runs once a day.
It writes the version and the checksum of the latest release into `eagle-eye`.
To update the cask immediately after a release, run this command:

```sh
gh workflow run update.yml --repo seijikohara/homebrew-tap
```

GitHub disables the schedule after 60 days without activity in this repository.
To enable it again, run `gh workflow enable update.yml --repo seijikohara/homebrew-tap`.

The cask `eagle-eye@nightly` always downloads the current build, so it needs no update.

## Check a change

Run these commands before you commit a change:

```sh
brew style seijikohara/tap
brew audit --cask --strict --online --tap seijikohara/tap
```
