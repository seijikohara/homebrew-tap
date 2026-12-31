cask "yorozu" do
  version "2026.12.31-4"
  sha256 "813b706c9336e4c40fee80607d2c9727d9a7e6200a9a17b804a4cf6d1c02cb28"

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
