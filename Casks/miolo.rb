cask "miolo" do
  version "0.1.54"
  sha256 "a39ed52c9f0a507ec4804fe0749950c0ff4fea849e0f5336f16baae7d7a8ae2d"

  url "https://github.com/migsilva89/miolo/releases/download/v#{version}/Miolo.dmg"
  name "Miolo"
  desc "Personal AI agents that work in spaces and share one brain"
  homepage "https://miolo.migsilva.dev/"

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
