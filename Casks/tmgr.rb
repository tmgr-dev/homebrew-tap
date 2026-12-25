cask "tmgr" do
  version "0.9.370"
  sha256 "9525f34e1226c580774c065313c7b770b83ec1b1eee91d5d078786153461e948"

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
