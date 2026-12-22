cask "tmgr" do
  version "0.9.362"
  sha256 "0c9b31b3c983caa161f01c32c00109106dd87b6b6bcbb1ab0e49770fffe22740"

  url "https://github.com/tmgr-dev/frontend/releases/download/desktop-v#{version}/TMGR_#{version}_aarch64.dmg"
  name "TMGR"
  desc "Desktop app for TMGR task and AI agent session management"
  homepage "https://tmgr.dev"

  depends_on macos: ">= :ventura"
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
