class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.279"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.279/tmgr-1.0.279-aarch64-apple-darwin.tar.gz"
      sha256 "4d21de11514a4e2bae3ed4d23dccfe34c33d5a7a89fc4f817f7b7c8f41e598e3"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.279/tmgr-1.0.279-x86_64-apple-darwin.tar.gz"
      sha256 "9f787ff978ed08356299364d747ad737bd387e95cb691a75c63e73f5e9fd2a72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.279/tmgr-1.0.279-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce90ae68f4faa76ee83ee0af9b6bfccc872a13517ef208d88bfb60ec9cda30dd"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.279/tmgr-1.0.279-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e0d52b7b652557269deaeae8ad02018975087926110c2ba667e224c35e29ce8"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
