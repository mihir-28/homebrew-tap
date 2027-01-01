cask "scoot-app" do
  version "0.19"
  sha256 "d48197435d872cd70586bb4b20967e776b85b2af2759eb75a40755ddbb2e070e"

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
