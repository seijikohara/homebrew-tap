cask "wheelhouse@nightly" do
  version :latest
  sha256 :no_check

  url "https://github.com/seijikohara/wheelhouse/releases/download/nightly/Wheelhouse-nightly-arm64.zip"
  name "Wheelhouse"
  desc "Kubernetes manager that explains why a workload fails"
  homepage "https://github.com/seijikohara/wheelhouse"

  conflicts_with cask: "wheelhouse"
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

    The nightly build has no version number, so "brew upgrade" skips the build.
    To update the build, name the cask:

      brew upgrade --cask #{token}
  EOS
end
