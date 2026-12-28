cask "kasane@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/kasane/releases/download/nightly/Kasane-nightly-arm64.zip"
  name "Kasane"
  desc "Japanese input method with live conversion and an on-device language model"
  homepage "https://github.com/seijikohara/kasane"

  conflicts_with cask: "kasane"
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

    This build has no version number, so "brew upgrade" skips it. To update:

      brew upgrade --cask #{token}
  EOS
end
