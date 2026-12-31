cask "tlack" do
  version "2026.12.31-1"
  sha256 "5b7ab1910fb61ebc92572c8605c8f41690b0f6d368da6c30c27e7416fcd128f8"

  url "https://github.com/seijikohara/tlack/releases/download/v#{version}/Tlack-macos-universal.dmg"
  name "Tlack"
  desc "Desktop client for Slack"
  homepage "https://github.com/seijikohara/tlack"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "tlack@nightly"
  depends_on macos: :ventura

  app "Tlack.app"

  uninstall quit: "io.github.seijikohara.tlack"

  zap trash: [
    "~/Library/Application Support/io.github.seijikohara.tlack",
    "~/Library/Caches/io.github.seijikohara.tlack",
    "~/Library/HTTPStorages/io.github.seijikohara.tlack*",
    "~/Library/Logs/io.github.seijikohara.tlack",
    "~/Library/WebKit/io.github.seijikohara.tlack",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start. If you
    trust the app, approve it:

      1. Open Tlack. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
