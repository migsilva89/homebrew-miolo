cask "miolo" do
  version "0.1.60"
  sha256 "ca1a5f774e6902383fc9cb2b29a7807b16f72fdcb286e928594afc7560d5da18"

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
