class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.276"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.276/tmgr-1.0.276-aarch64-apple-darwin.tar.gz"
      sha256 "0f2d47129d5cdcb0fd6492b4250ec0e712a91918cd82a25809734578ba44869a"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.276/tmgr-1.0.276-x86_64-apple-darwin.tar.gz"
      sha256 "dd9e672225abf5398c3c89655e9058ab561498cfb321e1a4a4fb0ff3d0a71113"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.276/tmgr-1.0.276-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d9dac1592d4d1511bae26eb2cc86e845b9ced2a1e92c19fc79138ef4361b4498"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.276/tmgr-1.0.276-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de06563f67f51a30970fb879347a06f590ac9aea2467cf656ee51f1968a5c1f0"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
