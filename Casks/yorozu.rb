cask "yorozu" do
  version "2026.12.31-2"
  sha256 "a0e36b4f94f95cf6537aa6dacf0133a0d9d394f35ca6b787bbc4ad3a48cc2c51"

  url "https://github.com/seijikohara/yorozu/releases/download/v#{version}/Yorozu-arm64.zip"
  name "Yorozu"
  desc "Database client that shows each change before it runs"
  homepage "https://github.com/seijikohara/yorozu"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "yorozu@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Yorozu.app"

  uninstall quit: "io.github.seijikohara.yorozu"

  zap trash: [
    "~/Library/Application Support/Relata",
    "~/Library/Application Support/Yorozu",
    "~/Library/Preferences/io.github.seijikohara.relata.plist",
    "~/Library/Preferences/io.github.seijikohara.yorozu.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Yorozu. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
