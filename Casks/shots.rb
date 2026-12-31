cask "shots" do
  version "2026.12.31-1"
  sha256 "84ca645d8de6966ad1134758d09975f649c7a4ae9ddc2192336e5d344cd51d84"

  url "https://github.com/seijikohara/shots/releases/download/v#{version}/Shots-arm64.zip"
  name "Shots"
  desc "Screenshot tool with annotations, redaction, and text recognition"
  homepage "https://github.com/seijikohara/shots"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "shots@nightly"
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
  EOS
end
