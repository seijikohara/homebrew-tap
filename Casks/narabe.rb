cask "narabe" do
  version "2026.12.31-1"
  sha256 "cd0a20c6382b43fc0e21ff745111ff6893d433f17a023e06d0816d483817bbce"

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
