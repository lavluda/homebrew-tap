cask "macproland" do
  version "0.5.0"
  sha256 "ddc30e97148ae5efd5ef162834c0026ff5a50e3922ec033b610f577569829414"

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
