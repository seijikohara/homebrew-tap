cask "valise" do
  version "2027.01.02-1"
  sha256 "3f21db2d598fe5e4bb9d4f9523c16a246e4bc571f5c5431f12d04256a667a5e1"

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
