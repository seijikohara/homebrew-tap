cask "valise" do
  version "2026.12.31-2"
  sha256 "dfac8ab0beb0e72ed4a0603460515ac171c3a98348e76f6ab182fb4e5a831470"

  url "https://github.com/seijikohara/valise/releases/download/v#{version}/Valise-arm64.zip"
  name "Valise"
  desc "Archive tool that shows the content before the extraction"
  homepage "https://github.com/seijikohara/valise"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "valise@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Valise.app"

  uninstall quit: "io.github.seijikohara.valise"

  zap trash: [
    "~/Library/Application Support/Valise",
    "~/Library/Preferences/io.github.seijikohara.valise.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Valise. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
