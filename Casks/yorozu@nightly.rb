cask "yorozu@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/yorozu/releases/download/nightly/Yorozu-nightly-arm64.zip"
  name "Yorozu"
  desc "Database client that shows each change before it runs"
  homepage "https://github.com/seijikohara/yorozu"

  conflicts_with cask: "yorozu"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Yorozu.app"

  uninstall quit: "io.github.seijikohara.yorozu"

  zap trash: [
    "~/Library/Application Support/Relata",
    "~/Library/Application Support/Yorozu",
    "~/Library/Preferences/io.github.seijikohara.relata.plist",
    "~/Library/Preferences/io.github.seijikohara.yorozu.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Yorozu. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
