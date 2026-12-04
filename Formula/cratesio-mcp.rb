class CratesioMcp < Formula
  desc "MCP server for querying crates.io - the Rust package registry"
  homepage "https://github.com/joshrotenberg/cratesio-mcp"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.7.0/cratesio-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "d7dc3e346ec1d9ab0969d82785b647aa02ee3d214d5932ed8fcd87e59c19575d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.7.0/cratesio-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "3760d0f04eb6bfb35912cd6f40dc86c3f4b6a57663ebb3622250224a1cfb64b1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.7.0/cratesio-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d779bf0d8cbaf577238b42c480ba51dd30e87e8851ccd4e9406bacf3dc0b1877"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.7.0/cratesio-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "276ba99de346266dadbf32ca0a4154032c3bb1944d6246a38ef0ee72cb639f92"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "cratesio-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cratesio-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cratesio-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cratesio-mcp"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
