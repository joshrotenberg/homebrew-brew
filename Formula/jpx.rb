class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.8.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.2/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "6570bdcfa96836f3bf3540a63ca4ac7d1b1b4bcc632a38856333f7a96173b246"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.2/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "36d0d719ab4cf4d0386038541517c585ee1aefaa34af4effc56d92439b4aa83a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.8.2/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f2086a2a81c358f4f07a235a43d02a113015b49bb0602904e89623337f7e510c"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
