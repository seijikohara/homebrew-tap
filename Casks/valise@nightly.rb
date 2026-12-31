cask "valise@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/valise/releases/download/nightly/Valise-nightly-arm64.zip"
  name "Valise"
  desc "Archive tool that shows the content before the extraction"
  homepage "https://github.com/seijikohara/valise"

  conflicts_with cask: "valise"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Valise.app"

  uninstall quit: "io.github.seijikohara.valise"

  zap trash: [
    "~/Library/Application Support/Valise",
    "~/Library/Preferences/io.github.seijikohara.valise.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Valise. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
