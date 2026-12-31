cask "kogu@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/kogu/releases/download/nightly/Kogu-nightly-arm64.zip"
  name "Kogu"
  desc "Toolbox for developers that recognizes the values you paste"
  homepage "https://github.com/seijikohara/kogu"

  conflicts_with cask: "kogu"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kogu.app"

  uninstall quit: "io.github.seijikohara.kogu"

  zap trash: [
    "~/Library/Application Support/io.github.seijikohara.kogu",
    "~/Library/Caches/io.github.seijikohara.kogu",
    "~/Library/Preferences/io.github.seijikohara.kogu.plist",
    "~/Library/WebKit/io.github.seijikohara.kogu",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Kogu. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
