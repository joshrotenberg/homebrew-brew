class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.1/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "74a2c381e0548b67aa645f9d4e1d7d17a279727af15199b6b2f9a4abcba7d48b"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.1/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "6d2eb19f704a317f83e1915d93204310969a3b00bffd69000ca934d862ba344c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.1/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "946fb2f9cbf38d1fe06455815cf28fda294ad75348950d180d2810396e5ef311"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
