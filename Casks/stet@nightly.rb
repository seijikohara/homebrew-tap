cask "stet@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/stet/releases/download/nightly/Stet-nightly-arm64.zip"
  name "Stet"
  desc "Markdown editor that proofreads English and Japanese text"
  homepage "https://github.com/seijikohara/stet"

  conflicts_with cask: "stet"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stet.app"

  uninstall quit: "io.github.seijikohara.stet"

  zap trash: [
    "~/Library/Application Support/Stet",
    "~/Library/Preferences/io.github.seijikohara.stet.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Stet. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
