cask "vicinity@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/vicinity/releases/download/nightly/Vicinity-nightly-arm64.zip"
  name "Vicinity"
  desc "Network and Wi-Fi scanner that explains connection problems"
  homepage "https://github.com/seijikohara/vicinity"

  conflicts_with cask: "vicinity"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vicinity.app"

  uninstall quit: "io.github.seijikohara.vicinity"

  zap trash: [
    "~/Library/Application Support/Vicinity",
    "~/Library/Preferences/io.github.seijikohara.vicinity.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Vicinity. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
