# Homebrew tap of seijikohara

[![Update](https://github.com/seijikohara/homebrew-tap/actions/workflows/update.yml/badge.svg?branch=main)](https://github.com/seijikohara/homebrew-tap/actions/workflows/update.yml)
[![License](https://img.shields.io/github/license/seijikohara/homebrew-tap)](LICENSE)

The [Homebrew](https://brew.sh) tap installs the macOS apps of [seijikohara](https://github.com/seijikohara).

[Apps](#apps) | [Install](#install-an-app) | [Update](#update-an-app) | [Remove](#remove-an-app) | [Maintain the tap](#maintain-the-tap)

## Apps

| App | Description | Release cask | Nightly cask | Requirements |
| --- | --- | --- | --- | --- |
| [Eagle Eye](https://github.com/seijikohara/eagle-eye) | System monitor | `eagle-eye` | `eagle-eye@nightly` | macOS 13 or later, Apple silicon |
| [Kasane](https://github.com/seijikohara/kasane) | Japanese input method | `kasane` | `kasane@nightly` | macOS 14 or later, Apple silicon |
| [Kogu](https://github.com/seijikohara/kogu) | Toolbox for developers | `kogu` | `kogu@nightly` | macOS 14 or later, Apple silicon |
| [Narabe](https://github.com/seijikohara/narabe) | Display manager | `narabe` | `narabe@nightly` | macOS 14 or later, Apple silicon |
| [Nenrin](https://github.com/seijikohara/nenrin) | Git client | `nenrin` | `nenrin@nightly` | macOS 14 or later, Apple silicon |
| [Pumice](https://github.com/seijikohara/pumice) | Maintenance tool | `pumice` | `pumice@nightly` | macOS 26 or later, Apple silicon |
| [Shots](https://github.com/seijikohara/shots) | Screenshot and annotation app | `shots` | `shots@nightly` | macOS 14 or later, Apple silicon |
| [Stet](https://github.com/seijikohara/stet) | Markdown editor | `stet` | `stet@nightly` | macOS 14 or later, Apple silicon |
| [Tlack](https://github.com/seijikohara/tlack) | Desktop client for Slack | `tlack` | `tlack@nightly` | macOS 13 or later, Apple silicon or Intel |
| [Valise](https://github.com/seijikohara/valise) | Archive tool | `valise` | `valise@nightly` | macOS 14 or later, Apple silicon |
| [Vicinity](https://github.com/seijikohara/vicinity) | Network and Wi-Fi scanner | `vicinity` | `vicinity@nightly` | macOS 14 or later, Apple silicon |
| [Wheelhouse](https://github.com/seijikohara/wheelhouse) | Kubernetes manager | `wheelhouse` | `wheelhouse@nightly` | macOS 14 or later, Apple silicon |
| [Yoake](https://github.com/seijikohara/yoake) | Sleep control | `yoake` | `yoake@nightly` | macOS 14 or later, Apple silicon |
| [Yorozu](https://github.com/seijikohara/yorozu) | Database client | `yorozu` | `yorozu@nightly` | macOS 14 or later, Apple silicon |

Each app has two casks:

- **Release cask:** The latest release
- **Nightly cask:** The latest commit of the development branch, with changes that no release contains

> [!NOTE]
> The commands in the next sections use `eagle-eye` as an example. Write the name of your cask instead.

## Install an app

1. Install the cask by its full name:

   ```sh
   brew install --cask seijikohara/tap/eagle-eye
   ```

2. Approve the app. Homebrew prints the approval steps at the end of the installation.

- **Trust:** With the full name, Homebrew [trusts](https://docs.brew.sh/Tap-Trust) only the cask and not the whole tap.
- **Approval:** macOS blocks the first start of an app from the tap, because Apple has not notarized the apps.
- **Approval steps:** To show the steps again, run `brew info --cask seijikohara/tap/eagle-eye`.
- **One cask:** You can install only one of the two casks of an app, because both casks contain the same app.
- **Other cask:** To switch to the other cask of an app, [remove](#remove-an-app) the installed cask first.

## Update an app

| Build | Command |
| --- | --- |
| Release | `brew upgrade --cask eagle-eye` |
| Nightly | `brew upgrade --cask eagle-eye@nightly` |

- **Release:** The cask contains a new release within one day.
- **Nightly build:** `brew upgrade` skips the build unless you name the cask, because the build has no version.
- **Approval:** macOS can block an app again after an update. Repeat the approval steps.

### Move to a new name

| Old cask | New cask |
| --- | --- |
| `relata` | `yorozu` |
| `relata@nightly` | `yorozu@nightly` |

An upgrade replaces the old app with the new app, after you trust the new cask:

```sh
brew trust --cask seijikohara/tap/yorozu
brew upgrade --cask yorozu
```

- **Trust:** Homebrew refuses to load the new cask without the trust, because you trusted only the old name.
- **Data:** The new app takes over the settings and the data of the old app.

## Remove an app

| Task | Command |
| --- | --- |
| Remove the app and keep its settings | `brew uninstall --cask eagle-eye` |
| Remove the app, its settings, and its data | `brew uninstall --zap --cask eagle-eye` |

## Maintain the tap

The section is for maintainers of the repository.
The [document standard](docs/document-standard.md) applies to the documents of the tap and of all apps.

### Update the release casks

The workflow [`update.yml`](.github/workflows/update.yml) runs once a day, and performs the steps for each app:

```mermaid
flowchart LR
    read[Read the latest release] --> known{Does the cask<br>contain the version?}
    known -- Yes --> done[End]
    known -- No --> download[Download the archive]
    download --> verify[Verify the origin]
    verify --> write[Write the version<br>and the checksum]
    write --> push[Push to main]
```

| Situation | Command |
| --- | --- |
| You want to update the casks immediately after a release. | `gh workflow run update.yml --repo seijikohara/homebrew-tap` |
| GitHub disabled the schedule after 60 days without activity in the repository. | `gh workflow enable update.yml --repo seijikohara/homebrew-tap` |

The nightly casks need no update, because each installation downloads the current build.

### Add an app

The workflow has three conditions for the releases of an app:

- **Archive:** The archive has the same file name in each release.
- **Attestation:** The release has an [artifact attestation](https://docs.github.com/en/actions/concepts/security/artifact-attestations). Without the attestation, the workflow cannot verify the origin of the archive, and the update fails.
- **Tag:** The tag has the format `vYYYY.MM.DD-N`, such as `v2026.12.31-1`.

To add the app:

1. Add the casks `Casks/<app>.rb` and `Casks/<app>@nightly.rb`. Use the casks of an existing app as a template.
2. Write the approval steps of the app in the `caveats` of both casks, because the README refers to the steps.
3. Add `<app>@nightly` to [`github_prerelease_allowlist.json`](audit_exceptions/github_prerelease_allowlist.json). Otherwise, `brew audit` rejects the cask, because the nightly build is a prerelease on GitHub.
4. Add an entry to the matrix in [`update.yml`](.github/workflows/update.yml):

   | Key | Value |
   | --- | --- |
   | `cask` | The name of the release cask |
   | `source` | The repository of the app, as `<owner>/<repository>` |
   | `archive` | The file name of the archive in each release |

5. Add a row to the [table of apps](#apps), in alphabetical order.
6. [Check the change](#check-a-change).

### Rename an app

1. Rename both casks, and change their content to the new name.
2. Add the old and the new name of each cask to [`cask_renames.json`](cask_renames.json), and to the table in [Move to a new name](#move-to-a-new-name).
3. Keep the paths of the old data in `zap`, if the app reads the old data.
4. Change the entries in `github_prerelease_allowlist.json`, `update.yml`, and the [table of apps](#apps).
5. [Check the change](#check-a-change).

### Check a change

`brew style` and `brew audit` read the clone that Homebrew manages, and no other clone of the repository.
Make the change in the clone of Homebrew, or check out your branch in the clone.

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

4. Revoke the trust after the check:

   ```sh
   brew untrust seijikohara/tap
   ```
