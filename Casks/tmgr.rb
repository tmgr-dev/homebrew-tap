cask "tmgr" do
  version "0.9.356"
  sha256 "18ee57be2e92193c1640328482e5451cb35137d9079df995eb8a6a89b3d8815d"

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
