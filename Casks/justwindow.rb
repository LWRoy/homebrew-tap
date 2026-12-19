# Keep the strategy in the cask so a saved copy can load without the tap's other files.
class JustWindowDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **options)
    filename = File.basename(url)
    tag = File.basename(File.dirname(url))
    options[:mirrors] = [
      "https://gitee.com/lwroy/justwindow/releases/download/#{tag}/#{filename}",
      "https://app.geofftools.cn/justwindow/downloads/#{filename}",
    ]
    super(url, name, version, **options)
  end
end

cask "justwindow" do
  version "1.3.12,48"
  sha256 "c5dcc6ac3ac5696396aec401cbcb406fee72fd651b2821871eaeedac0a1c7322"

  url "https://github.com/LWRoy/justwindow/releases/download/v#{version.csv.first}/justwindow-#{version.csv.first}-arm64.dmg",
      using: JustWindowDownloadStrategy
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
