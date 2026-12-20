cask "tmgr" do
  version "0.9.352"
  sha256 "1eb1da85001c8a7b1128f2ae3d776ed0a92b04574bab240a7e430fca5422ce20"

  url "https://github.com/tmgr-dev/frontend/releases/download/desktop-v#{version}/TMGR_#{version}_aarch64.dmg",
      verified: "github.com/tmgr-dev/frontend/"
  name "TMGR"
  desc "Desktop app for TMGR task and AI agent session management"
  homepage "https://tmgr.dev"

  depends_on arch: :arm64

  app "TMGR.app"

  zap trash: [
    "~/Library/Application Support/dev.tmgr.desktop",
    "~/Library/Caches/dev.tmgr.desktop",
    "~/Library/Preferences/dev.tmgr.desktop.plist",
    "~/Library/Saved Application State/dev.tmgr.desktop.savedState",
    "~/Library/WebKit/dev.tmgr.desktop",
  ]
end
