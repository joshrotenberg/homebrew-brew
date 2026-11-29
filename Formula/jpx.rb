class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.6.0/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "b063171be58ac6c51e22e5a10d00436771270ebbcbb5d2addb3522e9ce7ce19d"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.6.0/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "18f02213525567d106066cb7dcbc6375e08fc7af432e06a5c4ca11dd13529e03"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.6.0/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ca2abee94699bb4d94f6d04769a6f7e5c199e20430cf4809b9c7869dda2c63a2"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
