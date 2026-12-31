cask "pumice@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/pumice/releases/download/nightly/Pumice-nightly-arm64.zip"
  name "Pumice"
  desc "Maintenance tool that explains each change before it runs"
  homepage "https://github.com/seijikohara/pumice"

  conflicts_with cask: "pumice"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pumice.app"

  uninstall quit: "io.github.seijikohara.pumice"

  zap trash: [
    "~/Library/Application Support/Pumice",
    "~/Library/Preferences/io.github.seijikohara.pumice.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Pumice. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
