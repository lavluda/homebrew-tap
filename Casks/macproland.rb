cask "macproland" do
  version "0.3.0"
  sha256 "1ddb07609376ee3708ca3dc293cb989b328903c8eb3b8a1ef57fa7c1c8f1d9d9"

  url "https://macproland.com/download/Macproland-#{version}.zip"
  name "Macproland"
  desc "Keyboard-driven tiling window manager with workspaces"
  homepage "https://macproland.com/"

  livecheck do
    url "https://macproland.com/download/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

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
