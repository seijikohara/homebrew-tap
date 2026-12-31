cask "vicinity" do
  version "2026.12.31-2"
  sha256 "bc13af94edf35b539afd5c6b43db29f12a02c60e3475ba70ccdd1c403b1dfa4d"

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
