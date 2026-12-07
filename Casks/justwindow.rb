cask "justwindow" do
  version "1.3.10,46"
  sha256 "325595c8a97249acb0978b749d0a16e76f5f23848a1e3b04a7ad5332d82ec515"

  url "https://app.geofftools.cn/justwindow/downloads/justwindow-#{version.csv.first}-arm64.dmg"
  name "JustWindow"
  desc "Native taskbar and window manager"
  homepage "https://app.geofftools.cn/justwindow"

  livecheck do
    url "https://app.geofftools.cn/justwindow/updates/stable/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "JustWindow.app"

  uninstall quit: "cn.geofftools.justwindow"

  zap trash: [
    "~/Library/Application Support/JustWindow/Production/cn.geofftools.justwindow",
    "~/Library/Preferences/cn.geofftools.justwindow.plist",
  ]
end
