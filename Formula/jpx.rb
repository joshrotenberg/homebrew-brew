class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.7.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.2/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "ffc8b0325bfe7afb04d038d59ecc7f0a0f59cab7cebe1f7400e1b14729412b6d"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.2/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "068b9cb44e4dfacea701493b1212bb952a46b586359048d8d465b98ee6c1a458"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.2/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c402738f62e86c2f69215825605285416f13f3bcaef085b5654d90d190817f82"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
