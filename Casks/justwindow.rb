cask "justwindow" do
  version "1.3.11,47"
  sha256 "ff2e28ca58cc1d3a971d10ff6bbe79f22db719e5a35a95feb914c5fc32b3f4fd"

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
