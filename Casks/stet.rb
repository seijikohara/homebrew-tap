cask "stet" do
  version "2026.12.31-2"
  sha256 "eeed3bcc41dc6c768a20df2453052e1d57be4d4987b0eefa89197300e99db45d"

  url "https://github.com/seijikohara/stet/releases/download/v#{version}/Stet-arm64.zip"
  name "Stet"
  desc "Markdown editor that proofreads English and Japanese text"
  homepage "https://github.com/seijikohara/stet"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "stet@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stet.app"

  uninstall quit: "io.github.seijikohara.stet"

  zap trash: [
    "~/Library/Application Support/Stet",
    "~/Library/Preferences/io.github.seijikohara.stet.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Stet. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
