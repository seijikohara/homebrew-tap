cask "kasane" do
  version "2026.12.30-1"
  sha256 "cb8d8cf9d7d701710235814b749b5be23270e66541995a208eeb2b5643770812"

  url "https://github.com/seijikohara/kasane/releases/download/v#{version}/Kasane-arm64.zip"
  name "Kasane"
  desc "Japanese input method with live conversion and an on-device language model"
  homepage "https://github.com/seijikohara/kasane"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "kasane@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  input_method "Kasane.app"

  uninstall quit: [
    "io.github.seijikohara.inputmethod.Kasane",
    "io.github.seijikohara.Kasane.Settings",
  ]

  zap trash: [
    "~/Library/Application Support/Kasane",
    "~/Library/Preferences/io.github.seijikohara.inputmethod.Kasane.plist",
    "~/Library/Preferences/io.github.seijikohara.Kasane.Settings.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Run this command. In the warning, select "Done", not "Move to Trash":
           open ~/Library/Input\\ Methods/Kasane.app
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    After the first start, Kasane opens a window with the steps to add it to
    the input menu. If System Settings asks to enable Kasane, select "Allow".
  EOS
end
