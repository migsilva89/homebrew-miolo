cask "miolo" do
  version "0.1.62"
  sha256 "5a570a1b09afa411a38822b6e4609d80c216b88f788a5857d1fb89b379ce8468"

  url "https://github.com/migsilva89/miolo/releases/download/v#{version}/Miolo.dmg"
  name "Miolo"
  desc "Personal AI agents that work in spaces and share one brain"
  homepage "https://mioloai.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Miolo.app"

  uninstall launchctl: "app.miolo.service",
            quit:      "app.miolo.window"

  zap trash: [
    "~/Library/Application Support/app.miolo.window",
    "~/Library/Application Support/Miolo",
    "~/Library/Caches/app.miolo.window",
    "~/Library/LaunchAgents/app.miolo.service.plist",
    "~/Library/Preferences/app.miolo.window.plist",
    "~/Library/WebKit/app.miolo.window",
  ]
end
