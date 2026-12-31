cask "pumice" do
  version "2026.12.31-2"
  sha256 "0aa3dc5ef416114f1f7f8d5f4a06ac0fe1a38fb9f4e0f5782f36a63e8636e751"

  url "https://github.com/seijikohara/pumice/releases/download/v#{version}/Pumice-arm64.zip"
  name "Pumice"
  desc "Maintenance tool that explains each change before it runs"
  homepage "https://github.com/seijikohara/pumice"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "pumice@nightly"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pumice.app"

  uninstall quit: "io.github.seijikohara.pumice"

  zap trash: [
    "~/Library/Application Support/Pumice",
    "~/Library/Preferences/io.github.seijikohara.pumice.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Pumice. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
