cask "collie" do
  version "0.1.0"
  sha256 "41285f7ec9155810113fb4fdf894274d23673af3f9b4bbb258065f5b388531dc"

  url "https://github.com/life2you/collie-releases/releases/download/v#{version}/Collie-macos-arm64-v#{version}.zip"
  name "Collie"
  desc "Native Rust + GPUI desktop WeCom sentinel with local KB triage and read-only CLI investigation"
  homepage "https://github.com/life2you/collie-releases"

  depends_on arch: :arm64

  app "Collie.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Collie.app"]
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "-i", "com.collie.desktop", "#{appdir}/Collie.app"]
  end

  caveats <<~EOS
    1. 首次启动若提示缺少数据访问权限，按弹窗引导在「系统设置 → 隐私与安全性 → 完全磁盘访问权限」中添加 /Applications/Collie.app 并开启开关。
    2. macOS 端自动获取本地企业微信密钥需使用 Mac App Store 版企业微信 5.x（官网 DMG 加固版受系统安全机制限制）。
  EOS

  zap trash: [
    "~/.collie",
  ]
end
