cask "nenrin" do
  version "2027.01.01-1"
  sha256 "113ce882d0dcbdb2638e20bab665cd485385f23440b3987a07e591d28e00fa88"

  url "https://github.com/seijikohara/nenrin/releases/download/v#{version}/Nenrin-arm64.zip"
  name "Nenrin"
  desc "Git client that shows its commands and can undo them"
  homepage "https://github.com/seijikohara/nenrin"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "nenrin@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nenrin.app"

  uninstall quit: "io.github.seijikohara.nenrin"

  zap trash: [
    "~/Library/Application Support/Nenrin",
    "~/Library/Preferences/io.github.seijikohara.nenrin.plist",
  ]

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Nenrin. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
