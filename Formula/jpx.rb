class Jpx < Formula
  desc "JMESPath CLI with 400+ extended functions - a powerful jq alternative"
  homepage "https://github.com/joshrotenberg/jpx"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.0/jpx-aarch64-apple-darwin.tar.xz"
      sha256 "d025fd80c41a60a493c5ea677efdaba242d4eee58ee6912e4ff5ab2a834a560c"
    end
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.0/jpx-x86_64-apple-darwin.tar.xz"
      sha256 "4b6eb8248ab0b949d38a6bc18fccae7bdd4ccc8fdb9b297492ad766ee37630f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/joshrotenberg/jpx/releases/download/jpx-v0.7.0/jpx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c5f604379bfad89e9790afa8490ef0b3197ee07982b72c4c4d54e81198194275"
    end
  end

  def install
    bin.install "jpx"
  end

  test do
    assert_match "jpx", shell_output("#{bin}/jpx --version")
  end
end
