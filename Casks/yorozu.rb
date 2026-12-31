cask "yorozu" do
  version "2026.12.31-5"
  sha256 "e7e7826e46083804356432f8803cf46bd2e5bfe9c26970c2399e81f1b54c1f25"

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
