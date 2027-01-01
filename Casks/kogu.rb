cask "kogu" do
  version "2027.01.01-4"
  sha256 "949544ea5a773a818f274ffb3bcb567115505cc50cfb6f4220145cc02d9aa177"

  url "https://github.com/seijikohara/kogu/releases/download/v#{version}/Kogu-arm64.zip"
  name "Kogu"
  desc "Toolbox for developers that recognizes the values you paste"
  homepage "https://github.com/seijikohara/kogu"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "kogu@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kogu.app"

  uninstall quit: "io.github.seijikohara.kogu"

  zap trash: [
    "~/Library/Application Support/io.github.seijikohara.kogu",
    "~/Library/Caches/io.github.seijikohara.kogu",
    "~/Library/Preferences/io.github.seijikohara.kogu.plist",
    "~/Library/WebKit/io.github.seijikohara.kogu",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Kogu. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
