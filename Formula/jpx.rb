class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.0/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "b98a5a20d6fe0f2c94275878ea7edf5e2a336aebccbd56c1ece691c932b0bc11"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.0/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "286bf32d4a24efe8bcf16e923d12a1e890682352153ed508db76479844fbf8ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.0/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d100a0b97d3624d3820f3fff978f3815950411cd12031147dde54f2d03c9e17a"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
