cask "macproland" do
  version "0.3.1"
  sha256 "d980d397d58154ac65a3e1b1e1369af589e1ce6fd4b1e74ef5df2d38bfebc00e"

  url "https://macproland.com/download/Macproland-#{version}.zip"
  name "Macproland"
  desc "Keyboard-driven tiling window manager with workspaces"
  homepage "https://macproland.com/"

  livecheck do
    url "https://macproland.com/download/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Macproland.app"
  binary "#{appdir}/Macproland.app/Contents/MacOS/macproland"

  # Quitting puts hidden windows back on screen. The login item is left for upgrades.
  uninstall quit: "dev.macproland.manager"

  zap launchctl: "dev.macproland.manager",
      trash:     [
        "~/.config/macproland",
        "~/Library/LaunchAgents/dev.macproland.manager.plist",
        "~/Library/Logs/Macproland",
      ]
end
