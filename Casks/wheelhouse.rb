cask "wheelhouse" do
  version "2027.01.01-4"
  sha256 "5157ddcde51e5421e8bab9a4513e0bfa3a3d300e030af3e4c4b90ae3e8e1f8de"

  url "https://github.com/seijikohara/wheelhouse/releases/download/v#{version}/Wheelhouse-arm64.zip"
  name "Wheelhouse"
  desc "Kubernetes manager that explains why a workload fails"
  homepage "https://github.com/seijikohara/wheelhouse"

  livecheck do
    url :url
    regex(/^v?(\d{4}(?:\.\d{2}){2}-\d+)$/i)
    strategy :github_latest
  end

  conflicts_with cask: "wheelhouse@nightly"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Wheelhouse.app"

  uninstall quit: "io.github.seijikohara.wheelhouse"

  zap trash: "~/Library/Preferences/io.github.seijikohara.wheelhouse.plist"

  caveats <<~EOS
    Apple has not notarized #{token}, so macOS blocks the first start after
    each installation and each update. If you trust the app, approve it:

      1. Open Wheelhouse. In the warning, select "Done", not "Move to Trash".
      2. Open System Settings > Privacy & Security.
      3. Under "Security", select "Open Anyway" within one hour.
  EOS
end
