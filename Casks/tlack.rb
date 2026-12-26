cask "tlack" do
  version "0.1.0"
  sha256 "16d079a5796648a25df727d9ebf3e11b9e4a253108e8363e575a689fa3458433"

  url "https://github.com/seijikohara/tlack/releases/download/v#{version}/Tlack-macos-universal.dmg"
  name "Tlack"
  desc "Desktop client for Slack"
  homepage "https://github.com/seijikohara/tlack"

  livecheck do
    url :url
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

      1. Open Tlack, and close the warning.
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
