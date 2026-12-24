class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.281"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.281/tmgr-1.0.281-aarch64-apple-darwin.tar.gz"
      sha256 "d5a24a9735b1c6ad2790f6e051bfcfc9cdc86d937fddb2acb33760c0616d533c"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.281/tmgr-1.0.281-x86_64-apple-darwin.tar.gz"
      sha256 "c928dadab3b2d81357df66d445373c586b4db2a5bb529872b053d341e263874c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.281/tmgr-1.0.281-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ead63b5caedc9806ffd37ba40bb307911a5910884a6f9ba56319fa82a1f8a80"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.281/tmgr-1.0.281-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b503cfa304572d6971394c812a64e5ec862478128dfdcd0b6b673344bac63937"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
