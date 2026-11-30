class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.7.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.1/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "0f2b51a4cc6e5137b8d87c5363c23694c3db137ab692d1a07d53713124f99391"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.1/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "0ca9fe7c96890b396998bbd1e501981eef3ecfadefa0cb829f55cc535de2bae1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.1/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "36693ef126e1088fbf3006b8a9094af257b5dd5346468a1c670d3d8c5e9111e3"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
