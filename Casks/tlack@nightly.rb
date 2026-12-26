cask "tlack@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/tlack/releases/download/nightly/Tlack-nightly-macos-universal.dmg"
  name "Tlack"
  desc "Desktop client for Slack"
  homepage "https://github.com/seijikohara/tlack"

  conflicts_with cask: "tlack"
  depends_on macos: :ventura

  app "Tlack.app"

  uninstall quit: "io.github.seijikohara.tlack"

  zap trash: [
    "~/Library/Application Support/io.github.seijikohara.tlack",
    "~/Library/Caches/io.github.seijikohara.tlack",
    "~/Library/HTTPStorages/io.github.seijikohara.tlack*",
    "~/Library/Logs/io.github.seijikohara.tlack",
    "~/Library/WebKit/io.github.seijikohara.tlack",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Tlack, and close the warning.
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    This build has no version number, so "brew upgrade" skips it. To update:

      brew upgrade --cask #{token}
  EOS
end
