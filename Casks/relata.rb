cask "relata" do
  version "2026.12.31-1"
  sha256 "28e95b94956cf99914fdc9ffcf132fba3982b08cc386b2806acfce148fb28f47"

  url "https://github.com/seijikohara/relata/releases/download/v#{version}/Relata-arm64.zip"
  name "Relata"
  desc "Database client that shows each change before it runs"
  homepage "https://github.com/seijikohara/relata"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "relata@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Relata.app"

  uninstall quit: "io.github.seijikohara.relata"

  zap trash: [
    "~/Library/Application Support/Relata",
    "~/Library/Preferences/io.github.seijikohara.relata.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Relata. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
