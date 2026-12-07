# Homebrew Tap

## 安装只是视窗

只是视窗是一款 macOS 任务栏和窗口管理工具，适用于 Apple Silicon Mac，系统要求为 macOS 14 或更新版本。[只是视窗 官网](https://app.geofftools.cn/justwindow)

```sh
brew install --cask LWRoy/tap/justwindow
```

Homebrew 会下载官网提供的正式 DMG，并将 `只是视窗.app` 安装到「应用程序」。首次打开后，按应用引导授予辅助功能权限。使用窗口缩略图时，还需授予屏幕录制权限。

## 更新与卸载

可以在 只是视窗 设置中检查更新，也可以用 Homebrew 更新。

```sh
brew update
brew upgrade --cask LWRoy/tap/justwindow
```

卸载前，可在应用设置里关闭登录启动。常规卸载保留 只是视窗 设置。

```sh
brew uninstall --cask LWRoy/tap/justwindow
```

## 维护

[Cask 定义](Casks/justwindow.rb)跟随 只是视窗 的稳定发行。
