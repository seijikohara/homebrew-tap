cask "yoake" do
  version "2026.12.31-2"
  sha256 "d52513c6e4a33f0f9786ef5b8baadced988114c83fe058d2a8defd6a1ceed463"

  url "https://github.com/seijikohara/yoake/releases/download/v#{version}/Yoake-arm64.zip"
  name "Yoake"
  desc "Sleep control with sessions that end with the work"
  homepage "https://github.com/seijikohara/yoake"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "yoake@nightly"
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
  EOS
end
