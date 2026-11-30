class CratesioMcp < Formula
  desc "MCP server for querying crates.io - the Rust package registry"
  homepage "https://github.com/joshrotenberg/cratesio-mcp"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.6.1/cratesio-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "f9aedeee7018214cfd424659a29236575179a334579d6c1b78162d3c661d5cb8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.6.1/cratesio-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "de58b5f203f24c4570adf4a14262cac983ce5d4da51d0756da483bf2cb314eab"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.6.1/cratesio-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a61275837a22c839c7f525d22b7c39e71beb00ddf776da777a7e7f8420eea921"
    end
    if Hardware::CPU.intel?
      url "https://github.com/joshrotenberg/cratesio-mcp/releases/download/v0.6.1/cratesio-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dce9fd036d21c678cc7618d65abd7a473e968fc4a9bf27382ab53be15bca4505"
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
