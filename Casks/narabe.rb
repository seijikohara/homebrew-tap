cask "narabe" do
  version "2027.01.01-2"
  sha256 "9906a6e77789c728e68a0b136d35cbf7a0ab37724f517530f162ca2e3a663148"

  url "https://github.com/seijikohara/narabe/releases/download/v#{version}/Narabe-arm64.zip"
  name "Narabe"
  desc "Display manager that matches the text sizes of all displays"
  homepage "https://github.com/seijikohara/narabe"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "narabe@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Narabe.app"

  uninstall quit: "io.github.seijikohara.narabe"

  zap trash: "~/Library/Preferences/io.github.seijikohara.narabe.plist"

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Narabe. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
