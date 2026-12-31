cask "vicinity" do
  version "2026.12.31-3"
  sha256 "ecd50c5d1a1bb9c24efbce2b6857f78b5d2476c77f9a23ce05a7ee5a1696daaf"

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
