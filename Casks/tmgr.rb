cask "tmgr" do
  version "0.9.353"
  sha256 "a92db36674f712c4a9cb989c1db8cdeb07b8a7d916af2d422c1d3773360b0c69"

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
