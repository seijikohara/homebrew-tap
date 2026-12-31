cask "eagle-eye@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/eagle-eye/releases/download/nightly/EagleEye-nightly-arm64.zip"
  name "Eagle Eye"
  desc "System monitor that shows all resources and processes on one screen"
  homepage "https://github.com/seijikohara/eagle-eye"

  conflicts_with cask: "eagle-eye"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Eagle Eye.app"

  uninstall quit: "io.github.seijikohara.eagle-eye"

  zap trash: "~/Library/Preferences/io.github.seijikohara.eagle-eye.plist"

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Eagle Eye. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
