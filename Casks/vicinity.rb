cask "vicinity" do
  version "2027.01.01-2"
  sha256 "6641a56cb62d0dda6bdaf6b7254d3141161d7feb1ac936eba464f6a96b70e8a3"

  url "https://github.com/seijikohara/vicinity/releases/download/v#{version}/Vicinity-arm64.zip"
  name "Vicinity"
  desc "Network and Wi-Fi scanner that explains connection problems"
  homepage "https://github.com/seijikohara/vicinity"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "vicinity@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vicinity.app"

  uninstall quit: "io.github.seijikohara.vicinity"

  zap trash: [
    "~/Library/Application Support/Vicinity",
    "~/Library/Preferences/io.github.seijikohara.vicinity.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Vicinity. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
