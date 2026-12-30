cask "scoot-app" do
  version "0.13.8"
  sha256 "9d2acbd9a7077ef3a3ad3170a9eadda83e03a478c3ab967250ef50a8c2aab669"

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
