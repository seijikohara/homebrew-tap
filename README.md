# Homebrew tap of seijikohara

[![Update](https://github.com/seijikohara/homebrew-tap/actions/workflows/update.yml/badge.svg?branch=main)](https://github.com/seijikohara/homebrew-tap/actions/workflows/update.yml)
[![License](https://img.shields.io/github/license/seijikohara/homebrew-tap)](LICENSE)

This [Homebrew](https://brew.sh) tap installs the macOS apps of [seijikohara](https://github.com/seijikohara).
Each app has two casks: one for the latest release, and one for the nightly build.

[Apps](#apps) | [Install](#install-an-app) | [Update](#update-an-app) | [Remove](#remove-an-app) | [Maintain the tap](#maintain-the-tap)

## Apps

| App | Description | Release cask | Nightly cask | Requirements |
| --- | --- | --- | --- | --- |
| [Eagle Eye](https://github.com/seijikohara/eagle-eye) | System monitor | `eagle-eye` | `eagle-eye@nightly` | macOS 13 or later, Apple silicon |
| [Kasane](https://github.com/seijikohara/kasane) | Japanese input method | `kasane` | `kasane@nightly` | macOS 14 or later, Apple silicon |
| [Narabe](https://github.com/seijikohara/narabe) | Display manager | `narabe` | `narabe@nightly` | macOS 14 or later, Apple silicon |
| [Pumice](https://github.com/seijikohara/pumice) | Maintenance tool | `pumice` | `pumice@nightly` | macOS 26 or later, Apple silicon |
| [Relata](https://github.com/seijikohara/relata) | Database client | `relata` | `relata@nightly` | macOS 14 or later, Apple silicon |
| [Shots](https://github.com/seijikohara/shots) | Screenshot and annotation app | `shots` | `shots@nightly` | macOS 14 or later, Apple silicon |
| [Stet](https://github.com/seijikohara/stet) | Markdown editor | `stet` | `stet@nightly` | macOS 14 or later, Apple silicon |
| [Tlack](https://github.com/seijikohara/tlack) | Desktop client for Slack | `tlack` | `tlack@nightly` | macOS 13 or later, Apple silicon or Intel |
| [Valise](https://github.com/seijikohara/valise) | Archive tool | `valise` | `valise@nightly` | macOS 14 or later, Apple silicon |
| [Vicinity](https://github.com/seijikohara/vicinity) | Network and Wi-Fi scanner | `vicinity` | `vicinity@nightly` | macOS 14 or later, Apple silicon |
| [Wheelhouse](https://github.com/seijikohara/wheelhouse) | Kubernetes manager | `wheelhouse` | `wheelhouse@nightly` | macOS 14 or later, Apple silicon |
| [Yoake](https://github.com/seijikohara/yoake) | Sleep control | `yoake` | `yoake@nightly` | macOS 14 or later, Apple silicon |

The nightly build contains the latest development changes, which are not yet in a release.

The commands in the next sections use `eagle-eye` as an example.
Replace it with the cask of your app.

## Install an app

1. Install the cask by its full name:

   ```sh
   brew install --cask seijikohara/tap/eagle-eye
   ```

   With the full name, Homebrew [trusts](https://docs.brew.sh/Tap-Trust) only this cask and not the whole tap.

2. Approve the app. Apple has not notarized the apps in this tap, so macOS blocks the first start.
   Homebrew prints the approval steps at the end of the installation.

To show the approval steps again, run `brew info --cask seijikohara/tap/eagle-eye`.

You can install only one of the two casks of an app, because both contain the same app.
To switch to the other cask, [remove](#remove-an-app) the installed cask first.

## Update an app

To update a release, run this command:

```sh
brew upgrade --cask eagle-eye
```

The release cask contains a new release within one day.

To update a nightly build, name its cask:

```sh
brew upgrade --cask eagle-eye@nightly
```

A nightly cask has no version number, so `brew upgrade` without a cask name skips it.

macOS can block an app again after an update.
In that case, repeat the approval steps.

## Remove an app

To remove an app and keep its settings, run this command:

```sh
brew uninstall --cask eagle-eye
```

To remove the settings and the data of the app too, add the option `--zap`.

## Maintain the tap

This section is for maintainers of this repository.

### Update the release casks

The workflow [`update.yml`](.github/workflows/update.yml) runs once a day.
For each app, it verifies the origin of the latest release, and writes the version and the checksum into the release cask.
The nightly casks always download the current build, so they need no update.

To update the release casks immediately after a release, run this command:

```sh
gh workflow run update.yml --repo seijikohara/homebrew-tap
```

GitHub disables the schedule after 60 days without activity in this repository.
To enable it again, run this command:

```sh
gh workflow enable update.yml --repo seijikohara/homebrew-tap
```

### Add an app

The workflow needs a GitHub release with a fixed archive name and an [artifact attestation](https://docs.github.com/en/actions/concepts/security/artifact-attestations).
Without the attestation, the workflow cannot verify the origin of the archive, and the update fails.

1. Add the casks `Casks/<app>.rb` and `Casks/<app>@nightly.rb`. Use the casks of an existing app as a template.
2. Write the approval steps of the app in the `caveats` of both casks, because this README refers to them.
3. Add `<app>@nightly` to [`github_prerelease_allowlist.json`](audit_exceptions/github_prerelease_allowlist.json). Otherwise, `brew audit` rejects the cask, because the nightly build is a prerelease on GitHub.
4. Add an entry to the matrix in [`update.yml`](.github/workflows/update.yml):

   | Key | Value |
   | --- | --- |
   | `cask` | The name of the release cask |
   | `source` | The repository of the app, as `<owner>/<repository>` |
   | `archive` | The file name of the archive in each release |
   | `tag` | A regular expression that matches the release tags |

5. Add a row to the [table of apps](#apps), in alphabetical order.
6. [Check the change](#check-a-change).

### Check a change

`brew style` and `brew audit` read the clone that Homebrew manages, and not other clones of this repository.
Make the change in that clone, or check out your branch there.

1. Open the clone:

   ```sh
   brew tap seijikohara/tap
   cd "$(brew --repository seijikohara/tap)"
   ```

2. Trust the whole tap, because `brew audit` refuses to load untrusted casks:

   ```sh
   brew trust seijikohara/tap
   ```

3. Check all casks before you commit the change:

   ```sh
   brew style seijikohara/tap
   brew audit --cask --strict --online --tap seijikohara/tap
   ```

To revoke the trust after the check, run `brew untrust seijikohara/tap`.
