cask "eagle-eye" do
  version "2026.12.31-1"
  sha256 "22d4a6d47d593b603d5e343dde22af84703c0505b1ba375db558e9684817e10d"

  url "https://github.com/seijikohara/eagle-eye/releases/download/v#{version}/EagleEye-arm64.zip"
  name "Eagle Eye"
  desc "System monitor that shows all resources and processes on one screen"
  homepage "https://github.com/seijikohara/eagle-eye"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "eagle-eye@nightly"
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
  EOS
end
