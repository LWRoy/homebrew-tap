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
  version "1.3.13,50"
  sha256 "ed4001859bf6ec715d0daa2f48fbfa0216d638506ee7b6ede7ece285510af27d"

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
