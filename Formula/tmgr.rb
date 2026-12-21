class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.278"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.278/tmgr-1.0.278-aarch64-apple-darwin.tar.gz"
      sha256 "120aa164826c5f6564c6d9d5bebc019e4a65e1d8d88894a84bb36697a48cba4b"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.278/tmgr-1.0.278-x86_64-apple-darwin.tar.gz"
      sha256 "bdbfd1352c4e9705ede5760069ceed5bcdf0d778fe6c662da723fa6f9f227b53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.278/tmgr-1.0.278-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa704f51a6301ddd6cf8703f311c3607db70d8474cf7216f4f901e40f9a2116e"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.278/tmgr-1.0.278-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c7cfb38daa48fc39edcb786fba91d472751b07afdbd2e9fcf163e6d1a9d3026"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
