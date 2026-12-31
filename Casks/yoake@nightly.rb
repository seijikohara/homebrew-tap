cask "yoake@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/yoake/releases/download/nightly/Yoake-nightly-arm64.zip"
  name "Yoake"
  desc "Sleep control with sessions that end with the work"
  homepage "https://github.com/seijikohara/yoake"

  conflicts_with cask: "yoake"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Yoake.app"

  uninstall quit: "io.github.seijikohara.yoake"

  zap trash: "~/Library/Preferences/io.github.seijikohara.yoake.plist"

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Yoake. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
