cask "eagle-eye" do
  version "2026.12.25-1"
  sha256 "b528726b9062f09b114a7410d5d318d4773f905a96a00e6ba1c6cd6f8a016c41"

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

      1. Open Eagle Eye, and close the warning.
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
