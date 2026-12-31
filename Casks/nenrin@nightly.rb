cask "nenrin@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/nenrin/releases/download/nightly/Nenrin-nightly-arm64.zip"
  name "Nenrin"
  desc "Git client that shows its commands and can undo them"
  homepage "https://github.com/seijikohara/nenrin"

  conflicts_with cask: "nenrin"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nenrin.app"

  uninstall quit: "io.github.seijikohara.nenrin"

  zap trash: [
    "~/Library/Application Support/Nenrin",
    "~/Library/Preferences/io.github.seijikohara.nenrin.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Nenrin. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
