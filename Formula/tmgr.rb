class Tmgr < Formula
  desc "Command line tool for TMGR"
  homepage "https://tmgr.dev"
  version "1.0.280"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.280/tmgr-1.0.280-aarch64-apple-darwin.tar.gz"
      sha256 "ce078290134b37c1e788cdeeca8980f7851328533051a91cdbbc5703d108e423"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.280/tmgr-1.0.280-x86_64-apple-darwin.tar.gz"
      sha256 "e3acf9d95211133eb46ad57be2d75a13c3f83072118ae5f38e2e411df7729a59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.280/tmgr-1.0.280-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e1082d95338face809fbc76cc82dbd74daa1f99ec687e850244322734c17bdf5"
    end
    on_intel do
      url "https://github.com/tmgr-dev/frontend/releases/download/cli-v1.0.280/tmgr-1.0.280-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dccc23a1e8b98a7b9a57a6616fbfd0593a4083f6626c38f6467d2d579e500694"
    end
  end

  def install
    bin.install "tmgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmgr --version")
  end
end
