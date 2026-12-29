cask "kasane" do
  version "2026.12.29-2"
  sha256 "df0da1e54bade635504126378234fd9298285957b10c216b87e01028233de46c"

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

      1. Run this command, and close the warning:
           open ~/Library/Input\\ Methods/Kasane.app
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    After the first start, Kasane opens a window with the steps to add it to
    the input menu. If System Settings asks to enable Kasane, select "Allow".
  EOS
end
