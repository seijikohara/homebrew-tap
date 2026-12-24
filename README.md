# Homebrew tap of seijikohara

This repository contains [Homebrew](https://brew.sh) casks for macOS apps.

| Cask | App |
| --- | --- |
| `eagle-eye@nightly` | The latest build of [Eagle Eye](https://github.com/seijikohara/eagle-eye), a system monitor |

To install a cask, use its full name:

```sh
brew install --cask seijikohara/tap/eagle-eye@nightly
```

Homebrew then trusts only this cask and not the whole tap.
For the first start of the app, read [Approve the app](https://github.com/seijikohara/eagle-eye#approve-the-app).

## Check a change

Run these commands before you commit a change:

```sh
brew style seijikohara/tap
brew audit --cask --strict --online seijikohara/tap/eagle-eye@nightly
```
