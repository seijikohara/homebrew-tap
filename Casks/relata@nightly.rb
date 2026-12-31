cask "relata@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/relata/releases/download/nightly/Relata-nightly-arm64.zip"
  name "Relata"
  desc "Database client that shows each change before it runs"
  homepage "https://github.com/seijikohara/relata"

  conflicts_with cask: "relata"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Relata.app"

  uninstall quit: "io.github.seijikohara.relata"

  zap trash: [
    "~/Library/Application Support/Relata",
    "~/Library/Preferences/io.github.seijikohara.relata.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Relata. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
