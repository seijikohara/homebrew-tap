cask "shots@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/shots/releases/download/nightly/Shots-nightly-arm64.zip"
  name "Shots"
  desc "Screenshot tool with annotations, redaction, and text recognition"
  homepage "https://github.com/seijikohara/shots"

  conflicts_with cask: "shots"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Shots.app"

  uninstall quit: "io.github.seijikohara.shots"

  zap trash: "~/Library/Preferences/io.github.seijikohara.shots.plist"

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Shots. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    After the first start, Shots explains how to allow the screen recording.
    macOS does not apply the permission to the next build. To repair the
    permission after an update:

      1. Open System Settings > Privacy & Security.
      2. Under "Screen & System Audio Recording", remove Shots with the "-"
         button.
      3. Open Shots, and follow the steps in its window.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
