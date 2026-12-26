cask "scoot-android" do
  version "0.3"
  sha256 "4e870f73bedc0ffef668d6cdc46b8ae35211f099003d9dff0a1b4aa17156c428"

  url "https://github.com/mihir-28/scoot/releases/download/v#{version}/Scoot.zip"
  name "Scoot"
  desc "Browse, copy and back up Android phones over USB or Wi-Fi"
  homepage "https://github.com/mihir-28/scoot"

  conflicts_with cask: "scoot"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Scoot.app"

  uninstall quit: "local.scoot.app"

  zap launchctl: "local.scoot.arrival",
      trash:     [
        "~/Library/LaunchAgents/local.scoot.arrival.plist",
        "~/Library/Preferences/local.scoot.app.plist",
      ]

  caveats <<~EOS
    Scoot isn't notarized by Apple. The first time you open it, click Done, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
