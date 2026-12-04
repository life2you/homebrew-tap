cask "rowbridge" do
  version "0.10.0"
  sha256 "9d5b095ac7d1abd1a453b9076aaf843fac1890cd049ce0d8b518247df8a6e57d"

  url "https://github.com/life2you/rowbridge/releases/download/v#{version}/RowBridge_#{version}_aarch64.dmg"
  name "RowBridge"
  desc "MySQL data sync tool that copies tables by primary-key batches"
  homepage "https://github.com/life2you/rowbridge"

  # 新版 Homebrew 禁用了 depends_on macos:，最低系统版本由 Info.plist 的
  # LSMinimumSystemVersion 保证，这里不要再加。
  depends_on arch: :arm64

  app "RowBridge.app"
  binary "#{appdir}/RowBridge.app/Contents/MacOS/rowbridge-mcp"
  binary "#{appdir}/RowBridge.app/Contents/MacOS/rowbridge-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/RowBridge.app"]
    run "/usr/bin/codesign", args: ["--force", "--deep", "--sign", "-", "{{appdir}}/RowBridge.app"]
  end

  caveats <<~EOS
    RowBridge 未做 Apple 开发者签名，首次启动若提示"已损坏"，可在终端运行：
      xattr -cr /Applications/RowBridge.app

    默认连接 localhost:3306。建议先用测试库验证：
      源 127.0.0.1:3307  目标 127.0.0.1:3308

    已同时安装命令行工具 rowbridge-cli 与 MCP Server 命令 rowbridge-mcp（stdio），可在终端或 Claude/Codex/Pi/Antigravity 等 Agent 客户端中直接调用。
  EOS

  zap trash: [
    "~/Library/Application Support/com.rowbridge.app",
    "~/Library/Caches/com.rowbridge.app",
    "~/Library/Preferences/com.rowbridge.app.plist",
    "~/Library/Saved Application State/com.rowbridge.app.savedState",
  ]
end
