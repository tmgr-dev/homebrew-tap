class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.282"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.282/tmgr-1.0.282-aarch64-apple-darwin.tar.gz"
      sha256 "ce9041b9cc8f3b56f559c1fca2ec413c0b4c3a385c95af65c2a6e16cff504910"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.282/tmgr-1.0.282-x86_64-apple-darwin.tar.gz"
      sha256 "b40995e7fa9f8443a004f435cd1833c1ab59e0175f541ed81b0f111432cff5c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.282/tmgr-1.0.282-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3edf6896218b784bb7c4b26f87866a57768e338eb1d9c4d742cb7a97980b9bb6"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.282/tmgr-1.0.282-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b814ee75c89a9c56d6613502702d73949579d135d5d3f676658ea49307a432db"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
