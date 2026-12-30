cask "scoot-app" do
  version "0.16"
  sha256 "b9c24d6a0883268943911b3e5e614bd81996d6325766488fbf85aee09276a3ea"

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
