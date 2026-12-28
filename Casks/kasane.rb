cask "kasane" do
  version "2026.12.28-1"
  sha256 "7213012eb4ad01a8014fab2939df290e0e2224a1d6adb3b381dbd6b82b82a661"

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

  uninstall quit: "io.github.seijikohara.inputmethod.Kasane"

  zap trash: [
    "~/Library/Application Support/Kasane",
    "~/Library/Preferences/io.github.seijikohara.inputmethod.Kasane.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Run this command, and close the warning:
           open ~/Library/Input\\ Methods/Kasane.app
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    If the input menu does not contain Kasane, log out and log in again. Then
    add Kasane in System Settings > Keyboard > Input Sources > Edit.
  EOS
end
