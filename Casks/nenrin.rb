cask "nenrin" do
  version "2027.01.01-4"
  sha256 "59178b0c86fbb579254c795464efece887892a9db782e22efd41cdcf3b526d37"

  url "https://github.com/seijikohara/nenrin/releases/download/v#{version}/Nenrin-arm64.zip"
  name "Nenrin"
  desc "Git client that shows its commands and can undo them"
  homepage "https://github.com/seijikohara/nenrin"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "nenrin@nightly"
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
  EOS
end
