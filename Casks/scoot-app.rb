cask "scoot-app" do
  version "0.13.4"
  sha256 "688d5d2648acf97bbbd0f74683e5ab50292555f86c0c4ab26f7fde666c8b8f86"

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
