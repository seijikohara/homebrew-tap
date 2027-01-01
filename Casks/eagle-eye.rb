cask "eagle-eye" do
  version "2027.01.01-3"
  sha256 "429c5d63732b2a518ff9d72ad8b4a4fc3c28ff13af4a45e4f979bb10688183ac"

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
