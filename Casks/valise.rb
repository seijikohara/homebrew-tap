cask "valise" do
  version "2027.01.01-2"
  sha256 "69db6a762051e7801283e6e7134ba74287b8f9fa43674f45562bd167ea4bdceb"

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
